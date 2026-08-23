module Main (main) where

import qualified Data.Char as Char
import qualified Data.Text as Text
import qualified Data.Text.IO as TextIO

normalize :: Text.Text -> Text.Text
normalize = Text.unwords . Text.words . Text.map (\c -> if Char.isControl c then ' ' else c)

main :: IO ()
main = do
  input <- TextIO.getContents
  let value = normalize input
  TextIO.putStrLn (Text.pack "project=csv-pipeline status=ready chars=" <> Text.pack (show (Text.length value)))
