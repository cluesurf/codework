Option Strict On
Option Explicit On

Imports System
Imports System.Collections.Generic
Imports System.Globalization
Imports System.Text
Imports System.Threading.Tasks

Public Structure ImageOutput
    Public PgmBytes As Byte()
    Public MinByte As Integer
    Public MaxByte As Integer
    Public Mean As Double
    Public PixelSum As Long
End Structure

Public Module Code
    Private Function ClampInt(value As Integer, lo As Integer, hi As Integer) As Integer
        If value < lo Then Return lo
        If value > hi Then Return hi
        Return value
    End Function

    Private Sub RunRows(workers As Integer, rowCount As Integer, body As Action(Of Integer))
        If workers <= 1 Then
            For y As Integer = 0 To rowCount - 1
                body(y)
            Next
        Else
            Dim options As New ParallelOptions With {.MaxDegreeOfParallelism = workers}
            Parallel.For(0, rowCount, options, body)
        End If
    End Sub

    Private Function ParseP6Header(raw As Byte()) As (Width As Integer, Height As Integer, Offset As Integer)
        Dim index As Integer = 0
        Dim length As Integer = raw.Length
        Dim tokens As New List(Of String)(4)
        While tokens.Count < 4 AndAlso index < length
            While index < length
                Dim b As Byte = raw(index)
                If b <> 32 AndAlso b <> 9 AndAlso b <> 10 AndAlso b <> 13 Then Exit While
                index += 1
            End While
            If index < length AndAlso raw(index) = 35 Then
                While index < length AndAlso raw(index) <> 10
                    index += 1
                End While
                Continue While
            End If
            Dim start As Integer = index
            While index < length
                Dim b As Byte = raw(index)
                If b = 32 OrElse b = 9 OrElse b = 10 OrElse b = 13 OrElse b = 35 Then Exit While
                index += 1
            End While
            If index > start Then
                tokens.Add(Encoding.ASCII.GetString(raw, start, index - start))
            End If
        End While
        If tokens.Count < 4 OrElse tokens(0) <> "P6" OrElse Integer.Parse(tokens(3), CultureInfo.InvariantCulture) <> 255 Then
            Throw New InvalidOperationException("Expected binary P6 PPM with maxval 255")
        End If
        Return (Integer.Parse(tokens(1), CultureInfo.InvariantCulture), Integer.Parse(tokens(2), CultureInfo.InvariantCulture), index + 1)
    End Function

    Public Function ProcessImage(raw As Byte(), outW As Integer, outH As Integer, Optional workers As Integer = 1) As ImageOutput
        Dim header = ParseP6Header(raw)
        Dim inW As Integer = header.Width
        Dim inH As Integer = header.Height
        Dim offset As Integer = header.Offset

        Dim gray(inW * inH - 1) As Double
        For i As Integer = 0 To inW * inH - 1
            Dim p As Integer = offset + i * 3
            gray(i) = 0.299 * raw(p) + 0.587 * raw(p + 1) + 0.114 * raw(p + 2)
        Next

        Dim outCount As Integer = outW * outH
        Dim resized(outCount - 1) As Double
        RunRows(workers, outH, Sub(dy)
                                   Dim sy As Double = If(outH > 1, CDbl(dy) * (inH - 1) / (outH - 1), 0.0)
                                   Dim y0 As Integer = CInt(Math.Floor(sy))
                                   Dim y1 As Integer = Math.Min(y0 + 1, inH - 1)
                                   Dim fy As Double = sy - y0
                                   Dim oneMinusFy As Double = 1.0 - fy
                                   Dim rowY0 As Integer = y0 * inW
                                   Dim rowY1 As Integer = y1 * inW
                                   Dim outRow As Integer = dy * outW
                                   For dx As Integer = 0 To outW - 1
                                       Dim sx As Double = If(outW > 1, CDbl(dx) * (inW - 1) / (outW - 1), 0.0)
                                       Dim x0 As Integer = CInt(Math.Floor(sx))
                                       Dim x1 As Integer = Math.Min(x0 + 1, inW - 1)
                                       Dim fx As Double = sx - x0
                                       Dim oneMinusFx As Double = 1.0 - fx
                                       resized(outRow + dx) =
                                           oneMinusFx * oneMinusFy * gray(rowY0 + x0) +
                                           fx * oneMinusFy * gray(rowY0 + x1) +
                                           oneMinusFx * fy * gray(rowY1 + x0) +
                                           fx * fy * gray(rowY1 + x1)
                                   Next
                               End Sub)

        Dim weights As Double() = {1.0, 4.0, 6.0, 4.0, 1.0}
        Dim blurred(outCount - 1) As Double
        RunRows(workers, outH, Sub(y)
                                   Dim outRow As Integer = y * outW
                                   For x As Integer = 0 To outW - 1
                                       Dim acc As Double = 0.0
                                       For ky As Integer = -2 To 2
                                           Dim sy As Integer = ClampInt(y + ky, 0, outH - 1) * outW
                                           Dim wy As Double = weights(ky + 2)
                                           For kx As Integer = -2 To 2
                                               Dim sx As Integer = ClampInt(x + kx, 0, outW - 1)
                                               acc += resized(sy + sx) * wy * weights(kx + 2)
                                           Next
                                       Next
                                       blurred(outRow + x) = acc / 256.0
                                   Next
                               End Sub)

        Dim edges(outCount - 1) As Double
        RunRows(workers, outH, Sub(y)
                                   Dim ym1 As Integer = ClampInt(y - 1, 0, outH - 1) * outW
                                   Dim y0 As Integer = y * outW
                                   Dim yp1 As Integer = ClampInt(y + 1, 0, outH - 1) * outW
                                   For x As Integer = 0 To outW - 1
                                       Dim xm1 As Integer = ClampInt(x - 1, 0, outW - 1)
                                       Dim xp1 As Integer = ClampInt(x + 1, 0, outW - 1)
                                       Dim gx As Double =
                                           -blurred(ym1 + xm1) + blurred(ym1 + xp1) -
                                           2.0 * blurred(y0 + xm1) + 2.0 * blurred(y0 + xp1) -
                                           blurred(yp1 + xm1) + blurred(yp1 + xp1)
                                       Dim gy As Double =
                                           -blurred(ym1 + xm1) - 2.0 * blurred(ym1 + x) - blurred(ym1 + xp1) +
                                           blurred(yp1 + xm1) + 2.0 * blurred(yp1 + x) + blurred(yp1 + xp1)
                                       edges(y0 + x) = Math.Sqrt(gx * gx + gy * gy)
                                   Next
                               End Sub)

        Dim minVal As Double = Double.PositiveInfinity
        Dim maxVal As Double = Double.NegativeInfinity
        For i As Integer = 0 To outCount - 1
            Dim mag As Double = edges(i)
            If mag < minVal Then minVal = mag
            If mag > maxVal Then maxVal = mag
        Next

        Dim headerBytes As Byte() = Encoding.ASCII.GetBytes($"P5{vbLf}{outW} {outH}{vbLf}255{vbLf}")
        Dim outBytes(headerBytes.Length + outCount - 1) As Byte
        Buffer.BlockCopy(headerBytes, 0, outBytes, 0, headerBytes.Length)

        Dim span As Double = maxVal - minVal
        Dim minByte As Integer = 255
        Dim maxByte As Integer = 0
        Dim pixelSum As Long = 0L

        For i As Integer = 0 To outCount - 1
            Dim value As Integer = If(span < 0.000000000001, 0, ClampInt(CInt(Math.Floor((edges(i) - minVal) * 255.0 / span + 0.5)), 0, 255))
            outBytes(headerBytes.Length + i) = CByte(value)
            If value < minByte Then minByte = value
            If value > maxByte Then maxByte = value
            pixelSum += value
        Next

        Dim mean As Double = CDbl(pixelSum) / outCount
        Return New ImageOutput With {
            .PgmBytes = outBytes,
            .MinByte = minByte,
            .MaxByte = maxByte,
            .Mean = mean,
            .PixelSum = pixelSum
        }
    End Function
End Module
