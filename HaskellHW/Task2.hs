import System.IO

everyThird :: [String] -> [String]
everyThird (_ : _ : x : xs) = x : everyThird xs
everyThird _ = []

test :: Bool
test = everyThird ["1", "2", "3", "4", "5", "6"] == ["3", "6"]
    && everyThird ["1", "2"] == []
    && everyThird [] == []

main :: IO ()
main = do
    file <- openFile "L1.html" ReadMode
    hSetEncoding file utf8
    text <- hGetContents file

    output <- openFile "result2.txt" WriteMode
    hSetEncoding output utf8
    hPutStr output (unlines (everyThird (lines text)))

    hClose output
    hClose file

    if test
        then putStrLn "Tests passed"
        else error "Tests failed"