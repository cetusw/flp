module Main where

import Lab4_1
import Data.Ord (comparing)
import qualified Data.Char
import qualified Data.Map as Map
import qualified Data.Set as Set

main :: IO ()
main = do
    -- ============================================================
    -- Data.List
    -- ============================================================

    putStrLn "=== myPartition ==="
    print (myPartition even [1..10])
    print (myPartition (> 'm') "haskell")
    print (myPartition (> 0) ([] :: [Int]))
    print (take 3 (fst (myPartition even [1..])))
    putStrLn ""

    putStrLn "=== myIsPrefixOf ==="
    print (myIsPrefixOf "has" "haskell")
    print (myIsPrefixOf "ask" "haskell")
    print (myIsPrefixOf [] [1, 2, 3])
    print (myIsPrefixOf [1, 2] [1..])
    putStrLn ""

    putStrLn "=== myNub ==="
    print (myNub [0, 1, 2, 3, 2, 1, 0])
    print (myNub "mississippi")
    print (myNub [7, 7, 7])
    putStrLn ""

    putStrLn "=== myIntersperse ==="
    print (myIntersperse 0 [1, 2, 3, 4])
    print (myIntersperse 0 [])
    print (myIntersperse '-' "Haskell")
    putStrLn ""

    putStrLn "=== myMaximumBy ==="
    print $ myMaximumBy (comparing length) ["cat", "elephant", "dog"]
    print $ myMaximumBy compare [3, 1, 4, 1, 5, 9, 2, 6]
    print $ myMaximumBy (comparing Data.Char.toUpper) "HelloWorld"
    putStrLn ""

    putStrLn "=== myAny ==="
    print $ myAny even []
    print $ myAny even [1, 3, 5, 7]
    print $ myAny (> 10) [1, 2, 3, 11, 4]
    putStrLn ""

    putStrLn "=== mySpan ==="
    print $ mySpan (< 1) ([1, 2, 5, 6, 7, 4])
    print $ mySpan (< 5) [1, 2, 3, 4, 5, 6, 7]
    print $ mySpan even [2, 4, 6, 1, 8, 10]
    putStrLn ""

    -- ============================================================
    -- Data.Char
    -- ============================================================

    putStrLn "=== myDigitToInt ==="
    print (myDigitToInt '7')
    print (myDigitToInt 'A')
    print (myDigitToInt 'f')
    putStrLn ""

    putStrLn "=== myToUpper ==="
    print $ Prelude.map myToUpper ['0'..'z']
    print $ Prelude.map myToUpper "hello, world!"
    print $ Prelude.map myToUpper "ABC123xyz"
    putStrLn ""


    -- ============================================================
    -- Data.Function
    -- ============================================================

    putStrLn "=== myOn ==="
    print (myOn compare length "Haskell" "Go")
    print (myOn (==) length "cat" "dog")
    print (myOn (+) abs (-5) 3)
    putStrLn ""


    -- ============================================================
    -- Data.Map
    -- ============================================================

    putStrLn "=== myFindWithDefault ==="
    let m = Map.fromList [(1, "one"), (2, "two"), (3, "three")]
    print (myFindWithDefault "?" 2 m)
    print (myFindWithDefault "?" 5 m)
    print (myFindWithDefault 0 'b' (Map.fromList (zip "abc" [1..])))
    putStrLn ""

    putStrLn "=== myMember ==="
    let map1 = Map.fromList [(1, "one"), (2, "two"), (3, "three")]
    print (myMember 2 map1)
    print (myMember 5 map1)
    print (myMember 1 Map.empty)
    putStrLn ""

    putStrLn "=== myMember2 ==="
    print (myMember2 2 map1)
    print (myMember2 5 map1)
    print (myMember2 1 Map.empty)
    putStrLn ""


    -- ============================================================
    -- Data.Set
    -- ============================================================

    putStrLn "=== mySetUnion ==="
    print (mySetUnion (Set.fromList [1, 2, 3]) (Set.fromList [3, 4, 5]))
    print (mySetUnion (Set.fromList "abc") Set.empty)
    print (mySetUnion Set.empty (Set.empty :: Set.Set Int))
    putStrLn ""

    putStrLn "=== myIsSubsetOf ==="
    print (myIsSubsetOf (Set.fromList [2, 3]) (Set.fromList [1, 2, 3, 4]))
    print (myIsSubsetOf (Set.fromList [1, 2, 3]) (Set.fromList [1, 2, 3]))
    print (myIsSubsetOf (Set.fromList [2, 5]) (Set.fromList [1, 2, 3, 4]))
    putStrLn ""

    putStrLn "=== myLookupGT ==="
    print $ myLookupGT 3 (Set.fromList [1, 2, 5, 6, 7, 4])
    print $ myLookupGT 10 (Set.fromList [1, 2, 3])
    print $ myLookupGT 0 (Set.fromList [1, 2, 3])
