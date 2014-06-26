{-# LANGUAGE OverloadedStrings, ScopedTypeVariables #-}
import System.Process
import Data.Char
import Data.List
import Data.Aeson
import qualified Data.Text
import qualified Data.HashMap.Strict as HashMap
import Data.Text(Text)
import qualified Data.Text as Text
import qualified Data.ByteString.Lazy as L

o = object [ "firstname" .= ("Foo" :: Text)
                  , "lastname" .= ("Bar" :: Text)
                  , "age" .= (99 :: Int)

                  ]
main = do

   let o = object [ "firstname" .= ("Harold" :: Text)
                  , "lastname" .= ("Lloyd" :: Text)
                  , "age" .= (99 :: Int)
                  ]

   session "Dictionary-OPTIONS.md"
    [ "OPTIONS /users HTTP/1.1"
    , "Host: backbonejs-beginner.herokuapp.com"
    , ""
    ]

   out <- session "Dictionary-POST.md"
     [ "POST /users HTTP/1.1"
     , "User-Agent: curl/7.30.0"
     , "Host: backbonejs-beginner.herokuapp.com"
     , "Accept: */*"
     , "Content-Type: application/json"
     , "Content-Length: " ++ show (length (prepVal o) + 2)
     , ""
     , prepVal o
     ]

   let iD = findId out
   print iD
   
   let Object db = o
   let o = Object $ HashMap.insert "id" (String $ Text.pack iD) db
   print o

   out <- session "Dictionary-GET.md"
     [ "GET /users HTTP/1.1"   
     , "User-Agent: curl/7.30.0"
     , "Host: backbonejs-beginner.herokuapp.com"
     , "Accept: */*"
     , "Content-Length: 0"
     , ""
     ]

   session "Dictionary-OPTIONS.md"
     [ "OPTIONS /users/" ++ iD ++ " HTTP/1.1"
     , "Host: backbonejs-beginner.herokuapp.com"
     , ""
     ]

   session "Model-GET.md"
     [ "GET /users/" ++ iD ++ " HTTP/1.1"
     , "User-Agent: curl/7.30.0"
     , "Host: backbonejs-beginner.herokuapp.com"
     , "Accept: */*"
     , "Content-Length: 0"
     , ""
     ]

   let Object db = o
   let o = Object $ HashMap.insert "age" (Number 22) db
   print o

   out <- session "Model-PUT.md"
     [ "PUT /users/" ++ iD ++ " HTTP/1.1"
     , "User-Agent: curl/7.30.0"
     , "Host: backbonejs-beginner.herokuapp.com"
     , "Accept: */*"
     , "Content-Type: application/json"
     , "Content-Length: " ++ show (length (prepVal o) + 2)
     , ""
     , prepVal o
     ]


   out <- session "Model-DELETE.md"
     [ "DELETE /users/" ++ iD ++ " HTTP/1.1"
     , "User-Agent: curl/7.30.0"
     , "Host: backbonejs-beginner.herokuapp.com"
     , "Accept: */*"
     , ""
     ]

   return ()
   
   
session :: String -> [String] -> IO String
session fileName reqt = do
	out <- readProcess "nc" 
	      ["localhost","3000"] 
	    --  ["backbonejs-beginner.herokuapp.com","80"]
	   $ concat [ msg ++ "\r\n" | msg <- reqt ]
        print $ head reqt
        print $ out
        
        let msg = parse $ lines out        

	print msg
        let len = head ([ read $ dropWhile isSpace r | HDR _ "Content-Length:" r <- msg ] ++ [0]) :: Int
        let out' = map (\ v -> case v of
                                 HDR x _ _ -> x
                                 SPACE -> ""
                                 REST "" -> ""
                                 REST m | len /= 0 -> take len m
                                        | otherwise -> 
                                              let hex = takeWhile (not . isSpace) m 
                                                  sz :: Int = read $ "0x" ++ hex
                                              in hex ++ take (sz+2) (dropWhile (not . isSpace) m)
                        ) msg

        writeFile fileName $ unlines $
                [ "###### Request"] ++
                [ "" ] ++
                gap reqt ++
                [ "" ] ++
                [ "###### Response" ] ++
                [ "" ] ++
                gap (lines (unlines out'))
	return $ unlines out'
  where
          gap :: [String] -> [String]
          gap = map ("    " ++) . map reverse . map (dropWhile isSpace) . map reverse

-- Simple header

data REPL = HDR String String String | SPACE | REST String
        deriving Show

parse :: [String] -> [REPL]
parse (x:xs) 
   | all isSpace x = [SPACE,REST (unlines xs)]
   | otherwise     = HDR x (takeWhile (not . isSpace) x) (dropWhile (not . isSpace) x) : parse xs

chop :: String -> String
chop repl = head [ xs | xs <- scanr (:) [] repl,"\r\n\r\n" `isPrefixOf` xs ]        
  where        
  sz :: Int
  sz = head [ read (takeWhile isDigit (dropWhile (not . isDigit) xs)) | xs <- scanr (:) [] repl,"Content-Length:" `isPrefixOf` xs ]

-- find the id in the string message
findId :: String -> String
findId xs | "\"id\":\"" `isPrefixOf` xs = takeWhile (/= '"') (drop 6 xs)
          | otherwise  = findId (tail xs)


prepVal :: Value -> String
prepVal = map (chr.fromIntegral) . L.unpack .  encode 
