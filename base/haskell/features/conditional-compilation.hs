{-# LANGUAGE CPP #-}
module ConditionalCompilation (platformSep) where

platformSep :: String
#ifdef mingw32_HOST_OS
platformSep = "\\"
#else
platformSep = "/"
#endif

main :: IO ()
main = putStrLn platformSep
