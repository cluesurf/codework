Option Strict On
Option Explicit On

Imports System
Imports System.Collections.Generic
Imports System.Globalization
Imports System.Net.Http
Imports System.Text
Imports System.Threading
Imports System.Threading.Tasks

Public Structure JobInput
    Public Id As String
    Public TimeoutMs As Long
End Structure

Public Structure JobResult
    Public Id As String
    Public Kind As String
    Public Value As Long
    Public Status As Integer
End Structure

Public Module Code
    Public Async Function RunConcurrentJobsAsync(baseUrl As String, jobs As List(Of JobInput), concurrency As Integer) As Task(Of String)
        Dim workerCount As Integer = Math.Min(Math.Max(1, concurrency), Math.Max(1, jobs.Count))
        Using client As New HttpClient() With {.Timeout = Timeout.InfiniteTimeSpan}
            Using semaphore As New SemaphoreSlim(workerCount, workerCount)
                Dim runSingle = Async Function(job As JobInput) As Task(Of JobResult)
                                    Await semaphore.WaitAsync()
                                    Try
                                        Dim url As String = $"{baseUrl}/job/{Uri.EscapeDataString(job.Id)}"
                                        Using cts As New CancellationTokenSource(TimeSpan.FromMilliseconds(Math.Max(1L, job.TimeoutMs)))
                                            Try
                                                Using response As HttpResponseMessage = Await client.GetAsync(url, cts.Token)
                                                    Dim status As Integer = CInt(response.StatusCode)
                                                    If status <> 200 Then
                                                        Return New JobResult With {.Id = job.Id, .Kind = "http_error", .Value = 0L, .Status = status}
                                                    End If
                                                    Dim body As String = Await response.Content.ReadAsStringAsync(cts.Token)
                                                    Dim val As Long = Long.Parse(body.Trim(), CultureInfo.InvariantCulture)
                                                    Return New JobResult With {.Id = job.Id, .Kind = "ok", .Value = val, .Status = 200}
                                                End Using
                                            Catch
                                                Return New JobResult With {.Id = job.Id, .Kind = "timeout", .Value = 0L, .Status = 0}
                                            End Try
                                        End Using
                                    Finally
                                        semaphore.Release()
                                    End Try
                                End Function

                Dim tasks(jobs.Count - 1) As Task(Of JobResult)
                For i As Integer = 0 To jobs.Count - 1
                    tasks(i) = runSingle(jobs(i))
                Next

                Dim results As JobResult() = Await Task.WhenAll(tasks)
                Array.Sort(results, Function(a, b) String.CompareOrdinal(a.Id, b.Id))

                Dim okCount As Integer = 0
                Dim failCount As Integer = 0
                Dim checksum As Long = 0L
                Dim sb As New StringBuilder()

                For Each res As JobResult In results
                    If res.Kind = "ok" Then
                        okCount += 1
                        checksum += res.Value
                        sb.Append(res.Id).Append(" ok ").Append(res.Value).Append(vbLf)
                    ElseIf res.Kind = "http_error" Then
                        failCount += 1
                        sb.Append(res.Id).Append(" http_error ").Append(res.Status).Append(vbLf)
                    Else
                        failCount += 1
                        sb.Append(res.Id).Append(" timeout").Append(vbLf)
                    End If
                Next

                sb.Append("completed ").Append(okCount) _
                  .Append(" failed ").Append(failCount) _
                  .Append(" checksum ").Append(checksum)
                Return sb.ToString()
            End Using
        End Using
    End Function
End Module
