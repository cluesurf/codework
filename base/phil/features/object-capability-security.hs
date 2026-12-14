module ObjectCapabilitySecurity (FileReader, grantReadOnly, countLines, runAuthorized) where

-- Sealed capability granting read-only access to one specific file only.
newtype FileReader = FileReader { readContents :: IO String }

grantReadOnly :: FilePath -> FileReader
grantReadOnly path = FileReader (readFile path)

-- Untrusted consumer receives no ambient filesystem or network authority.
countLines :: FileReader -> IO Int
countLines reader = fmap (length . lines) (readContents reader)

runAuthorized :: IO Int
runAuthorized = countLines (grantReadOnly "/tmp/data.txt")
