structure Code = struct
  datatype outcome =
      Ok of Int64.int
    | HttpError of int
    | Timeout

  datatype phase = Connecting | Sending | Receiving

  type activeJob = {
    id : string,
    sock : (INetSock.inet, Socket.active Socket.stream) Socket.sock,
    deadline : Time.time,
    phase : phase ref,
    reqBytes : Word8Vector.vector,
    sent : int ref,
    chunks : Word8Vector.vector list ref
  }

  fun trim s =
    let
      val ss = Substring.dropr Char.isSpace (Substring.dropl Char.isSpace (Substring.full s))
    in
      Substring.string ss
    end

  fun parseOrigin url =
    let
      val stripped =
        if String.isPrefix "http://" url then String.extract (url, 7, NONE)
        else if String.isPrefix "https://" url then String.extract (url, 8, NONE)
        else url
      val (hostPort, prefix) =
        case String.fields (fn c => c = #"/") stripped of
          [] => ("127.0.0.1", "")
        | [hp] => (hp, "")
        | hp :: rest => (hp, "/" ^ String.concatWith "/" rest)
      val cleanPrefix =
        if String.isSuffix "/" prefix then String.substring (prefix, 0, String.size prefix - 1)
        else prefix
    in
      case String.fields (fn c => c = #":") hostPort of
        [h, p] => (h, getOpt (Int.fromString p, 80), cleanPrefix)
      | _ => (hostPort, 80, cleanPrefix)
    end

  fun parseHttpResponse raw =
    let
      val text = Byte.bytesToString raw
      val (headPart, bodyPart) = Substring.position "\r\n\r\n" (Substring.full text)
    in
      if Substring.size bodyPart < 4 then Timeout
      else
        let
          val body = trim (Substring.string (Substring.triml 4 bodyPart))
          val firstLine = hd (String.fields (fn c => c = #"\n") (Substring.string headPart))
          val parts = String.tokens Char.isSpace firstLine
        in
          case parts of
            _ :: codeStr :: _ =>
              (case Int.fromString codeStr of
                 SOME 200 =>
                   (case Int64.fromString (String.translate (fn #"-" => "~" | c => String.str c) body) of
                      SOME v => Ok v
                    | NONE => Timeout)
               | SOME code => HttpError code
               | NONE => Timeout)
          | _ => Timeout
        end
    end

  fun mergeSort cmp =
    let
      fun merge ([], ys) = ys
        | merge (xs, []) = xs
        | merge (x :: xs, y :: ys) =
            if cmp (x, y) then x :: merge (xs, y :: ys) else y :: merge (x :: xs, ys)
      fun split ([], a, b) = (a, b)
        | split ([x], a, b) = (x :: a, b)
        | split (x :: y :: rest, a, b) = split (rest, x :: a, y :: b)
      fun sort [] = []
        | sort [x] = [x]
        | sort xs = let val (a, b) = split (xs, [], []) in merge (sort a, sort b) end
    in
      sort
    end

  fun runJobs (baseUrl : string, jobs : (string * Int64.int) list, concurrency : int) : string list =
    let
      val (host, port, prefix) = parseOrigin baseUrl
      val ipAddr =
        case NetHostDB.fromString host of
          SOME a => a
        | NONE => NetHostDB.addr (valOf (NetHostDB.getByName host))
      val sockAddr = INetSock.toAddr (ipAddr, port)
      val maxActive = if concurrency < 1 then 1 else concurrency

      fun startJob (jobId, timeoutMs) =
        let
          val sock = INetSock.TCP.socket ()
          val ms = if timeoutMs < (1 : Int64.int) then (1 : Int64.int) else timeoutMs
          val deadline = Time.+ (Time.now (), Time.fromMilliseconds (Int64.toLarge ms))
          val reqStr =
            "GET " ^ prefix ^ "/job/" ^ jobId ^ " HTTP/1.1\r\n" ^
            "Host: " ^ host ^ ":" ^ Int.toString port ^ "\r\n" ^
            "Connection: close\r\n\r\n"
          val connected = Socket.connectNB (sock, sockAddr) handle _ => false
        in
          {
            id = jobId,
            sock = sock,
            deadline = deadline,
            phase = ref (if connected then Sending else Connecting),
            reqBytes = Byte.stringToBytes reqStr,
            sent = ref 0,
            chunks = ref []
          }
        end

      fun stepJob (job : activeJob, now : Time.time) : outcome option =
        if Time.>= (now, #deadline job) then
          (Socket.close (#sock job) handle _ => (); SOME Timeout)
        else
          case !(#phase job) of
            Connecting =>
              let
                val {wrs, ...} = Socket.select {
                  rds = [],
                  wrs = [Socket.sockDesc (#sock job)],
                  exs = [],
                  timeout = SOME Time.zeroTime
                } handle _ => {rds = [], wrs = [], exs = []}
              in
                if null wrs then NONE
                else (#phase job := Sending; stepJob (job, now))
              end
          | Sending =>
              let
                val totalLen = Word8Vector.length (#reqBytes job)
                val pos = !(#sent job)
              in
                if pos >= totalLen then (#phase job := Receiving; stepJob (job, now))
                else
                  let
                    val slice = Word8VectorSlice.slice (#reqBytes job, pos, NONE)
                  in
                    case (Socket.sendVecNB (#sock job, slice) handle _ => NONE) of
                      NONE => NONE
                    | SOME n =>
                        (#sent job := pos + n;
                         if pos + n >= totalLen then #phase job := Receiving else ();
                         NONE)
                  end
              end
          | Receiving =>
              (case (Socket.recvVecNB (#sock job, 4096) handle _ => SOME (Word8Vector.fromList [])) of
                 NONE => NONE
               | SOME chunk =>
                   if Word8Vector.length chunk = 0 then
                     let
                       val combined = Word8Vector.concat (rev (!(#chunks job)))
                       val () = Socket.close (#sock job) handle _ => ()
                     in
                       SOME (parseHttpResponse combined)
                     end
                   else (#chunks job := chunk :: !(#chunks job); NONE))

      fun eventLoop (pending, active, done) =
        if null pending andalso null active then done
        else if length active < maxActive andalso not (null pending) then
          eventLoop (tl pending, startJob (hd pending) :: active, done)
        else
          let
            val (rds, wrs) =
              List.foldl (fn (j, (rs, ws)) =>
                let val sd = Socket.sockDesc (#sock j) in
                  case !(#phase j) of
                    Receiving => (sd :: rs, ws)
                  | _ => (rs, sd :: ws)
                end) ([], []) active
            val _ = Socket.select {
              rds = rds,
              wrs = wrs,
              exs = [],
              timeout = SOME (Time.fromMilliseconds 2)
            } handle _ => {rds = [], wrs = [], exs = []}
            val now = Time.now ()
            fun partition ([], nextActive, nextDone) = (rev nextActive, nextDone)
              | partition (j :: js, nextActive, nextDone) =
                  (case stepJob (j, now) of
                     NONE => partition (js, j :: nextActive, nextDone)
                   | SOME res => partition (js, nextActive, (#id j, res) :: nextDone))
            val (stillActive, finished) = partition (active, [], done)
          in
            eventLoop (pending, stillActive, finished)
          end

      val results = mergeSort (fn ((a, _), (b, _)) => a < b) (eventLoop (jobs, [], []))

      fun formatAll ([], okCnt, failCnt, checksum, acc) =
            rev (("completed " ^ Int.toString okCnt ^ " failed " ^ Int.toString failCnt ^
                  " checksum " ^ Int64.toString checksum) :: acc)
        | formatAll ((id, Ok v) :: rest, okCnt, failCnt, checksum, acc) =
            let val vStr = String.translate (fn #"~" => "-" | c => String.str c) (Int64.toString v) in
              formatAll (rest, okCnt + 1, failCnt, checksum + v, (id ^ " ok " ^ vStr) :: acc)
            end
        | formatAll ((id, HttpError code) :: rest, okCnt, failCnt, checksum, acc) =
            formatAll (rest, okCnt, failCnt + 1, checksum, (id ^ " http_error " ^ Int.toString code) :: acc)
        | formatAll ((id, Timeout) :: rest, okCnt, failCnt, checksum, acc) =
            formatAll (rest, okCnt, failCnt + 1, checksum, (id ^ " timeout") :: acc)
    in
      formatAll (results, 0, 0, 0, [])
    end
end
