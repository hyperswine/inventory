C = use "sol/lib/project".
P = use "sol/lib/proc".
H = use "sol/lib/http".
ready : String -> String -> (tries : Int | measure tries) -> Int .
ready log prefix tries | tries <= 0 = error "server did not become ready; see {log}".
ready log prefix tries =
  lines = String.split 10 (readNow log);
  matches = List.filter (String.startsWith prefix) lines;
  case matches of
    line :: rest -> C.need (Try.parseInt (String.trim (String.sub line (String.len prefix) (String.len line - String.len prefix))))
  | [] -> _ = sleepMs 100; ready log prefix (tries - 1).
start argv dir log =
  C.need (P.startLogged log (P.withTimeout 90000 (P.inDir dir (P.spec argv)))).
request method url headers body =
  bytes = C.need (Utf8.encode body);
  C.need (Http.request (H.withDeadline 5000 H.defaultOptions) (HttpRequest method url headers bytes)).
get url = request "GET" url [] "".
body (HttpResponse status headers bytes) = C.need (Utf8.decode bytes).
status (HttpResponse status headers bytes) = status.
headers (HttpResponse status headers bytes) = headers.
