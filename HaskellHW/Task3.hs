import System.IO
import Text.Regex.PCRE
import qualified Data.Text as T
import qualified Data.Text.Encoding as E
import qualified Data.ByteString as B

getUrls :: String -> [String]
getUrls text = map (T.unpack . E.decodeUtf8 . (!! 1)) matches
    where
        matches = E.encodeUtf8 (T.pack text)
            =~ "<a href=\"(https://[^\"]+)\"" :: [[B.ByteString]]

test :: Bool
test = getUrls "<a href=\"https://example.com\">" == ["https://example.com"]
    && getUrls "Русский текст <a href=\"https://example.com\">" == ["https://example.com"]
    && getUrls "Hello" == []
    && getUrls "" == []

main :: IO ()
main = do
    file <- openFile "L1.html" ReadMode
    hSetEncoding file utf8
    text <- hGetContents file

    output <- openFile "result3.txt" WriteMode
    hSetEncoding output utf8
    hPutStr output (unlines (getUrls text))

    hClose output
    hClose file

    if test
        then putStrLn "Tests passed"
        else error "Tests failed"