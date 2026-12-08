import System.IO

countTags :: String -> Int
countTags text = length (filter (== '<') text)

test :: Bool
test = countTags "<h1>Hello</h1>" == 2
    && countTags "Hello" == 0
    && countTags "" == 0

main :: IO ()
main = do
    file <- openFile "L1.html" ReadMode
    hSetEncoding file utf8
    text <- hGetContents file
    print (countTags text)
    hClose file

    if test
       then putStrLn "Tests passed"
       else error "Tests failed"