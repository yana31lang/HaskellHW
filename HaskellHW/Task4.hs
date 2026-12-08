import System.IO
import Text.Regex.PCRE
import qualified Data.Text as T
import qualified Data.Text.Encoding as E
import qualified Data.ByteString as B

getHeaders :: String -> [String]
getHeaders text = map (T.unpack . E.decodeUtf8 . (!! 2)) matches
    where
        matches = E.encodeUtf8 (T.pack text)
            =~ "<[hH]([1-6])>(.*?)</[hH]\\1>" :: [[B.ByteString]]

test :: Bool
test = getHeaders "<h1>Hello</h1>" == ["Hello"]
    && getHeaders "<H3>World</H3>" == ["World"]
    && getHeaders "<h7>Hello</h7>" == []
    && getHeaders "<h1>One</h1><h2>Two</h2>" == ["One", "Two"]
    && getHeaders "<h2>Привет</h2>" == ["Привет"]
    && getHeaders "Русский текст <h3>Заголовок</h3>" == ["Заголовок"]
    && getHeaders "" == []

main :: IO ()
main = do
    file <- openFile "L1.html" ReadMode
    hSetEncoding file utf8
    text <- hGetContents file

    output <- openFile "result4.txt" WriteMode
    hSetEncoding output utf8
    hPutStr output (unlines (getHeaders text))

    hClose output
    hClose file

    if test
        then putStrLn "Tests passed"
        else error "Tests failed"