import qualified Data.Map as Map
import qualified Data.Set as Set

import Lab4

main :: IO ()
main = do
    print (myPartition even [1..10])
    print (myPartition (> 'm') "haskell")
    print (myPartition (> 0) ([] :: [Int]))
    print (take 3 (fst (myPartition even [1..])))
    putStrLn ""

    print (myIsPrefixOf "has" "haskell")
    print (myIsPrefixOf "ask" "haskell")
    print (myIsPrefixOf [] [1, 2, 3])
    print (myIsPrefixOf [1, 2] [1..])
    putStrLn ""

    print (myNub [0, 1, 2, 3, 2, 1, 0])
    print (myNub "mississippi")
    print (myNub [7, 7, 7])
    putStrLn ""

    let m = Map.fromList [(1, "one"), (2, "two"), (3, "three")]
    print (myFindWithDefault "?" 2 m)
    print (myFindWithDefault "?" 5 m)
    print (myFindWithDefault 0 'b' (Map.fromList (zip "abc" [1..])))
    putStrLn ""

    print (mySetUnion (Set.fromList [1, 2, 3]) (Set.fromList [3, 4, 5]))
    print (mySetUnion (Set.fromList "abc") Set.empty)
    print (mySetUnion Set.empty (Set.empty :: Set.Set Int))
