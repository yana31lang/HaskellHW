import System.IO
import GHC.IO.Encoding (mkTextEncoding)

main :: IO ()
main = do
    file <- openFile "result4.txt" ReadMode
    hSetEncoding file utf8
    text <- hGetContents file

    encoding <- mkTextEncoding "CP866"

    output <- openFile "result5.txt" WriteMode
    hSetEncoding output encoding
    hPutStr output text

    hClose output
    hClose file

    check <- openFile "result5.txt" ReadMode
    hSetEncoding check encoding
    result <- hGetContents check

    original <- readFile "result4.txt"

    if result == original
        then putStrLn "Tests passed"
        else error "Tests failed"

    hClose check