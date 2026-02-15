-- Ishrat Allybuxsh - 21338756
-- 2-3 Tree Implementation in Haskell
-- This program models a non-self-balancing 2-3 Tree
-- Written as part of assignment 2-3 Trees, to practice functional programming concepts

-- Define the data structure for 2-3 Tree
-- Nil represents an empty tree
-- TwoNode has 1 element and 2 children
-- ThreeNode has 2 elements and 3 children
data Tree23 a = Nil
              | TwoNode a (Tree23 a) (Tree23 a)
              | ThreeNode a a (Tree23 a) (Tree23 a) (Tree23 a)
              deriving (Eq, Show)

-- Function to add an element to the tree
-- Adds an element while preserving the 2-3 Tree properties
add :: (Ord a) => a -> Tree23 a -> Tree23 a
add x Nil = TwoNode x Nil Nil  -- Base case: Insert into an empty tree
add x (TwoNode y left right)   -- Case for a 2-node
  | x <= y    = ThreeNode x y (add x left) Nil right
  | otherwise = ThreeNode y x left Nil (add x right)
add x (ThreeNode y z left middle right)  -- Case for a 3-node
  | x <= y    = ThreeNode y z (add x left) middle right
  | x <= z    = ThreeNode y z left (add x middle) right
  | otherwise = ThreeNode y z left middle (add x right)

-- Function to check if an element exists in the tree
-- Recursively searches for the element
member :: (Ord a) => a -> Tree23 a -> Bool
member _ Nil = False  -- Base case: Element not found in an empty tree
member x (TwoNode y left right)
  | x == y    = True  -- Element found
  | x < y     = member x left  -- Search in the left subtree
  | otherwise = member x right -- Search in the right subtree
member x (ThreeNode y z left middle right)
  | x == y || x == z = True  -- Element matches either of the two keys
  | x < y            = member x left  -- Search in the left subtree
  | x <= z           = member x middle -- Search in the middle subtree
  | otherwise        = member x right -- Search in the right subtree

-- Function to calculate the height of the tree
-- Returns the maximum depth of the tree
height :: Tree23 a -> Int
height Nil = 0  -- Base case: Height of an empty tree is 0
height (TwoNode _ left right) =
  1 + max (height left) (height right)  -- Take the deeper subtree
height (ThreeNode _ _ left middle right) =
  1 + maximum [height left, height middle, height right]

-- Function to pretty-print the tree in a vertical format
-- Makes it easier to visualize the tree structure
prettyPrintVertical :: (Show a) => Tree23 a -> String
prettyPrintVertical = unlines . prettyLines
  where
    prettyLines Nil = ["nil"]  -- Empty tree is displayed as "nil"
    prettyLines (TwoNode x left right) =
      [show x] ++ map ("  " ++) (prettyLines left) ++ map ("  " ++) (prettyLines right)
    prettyLines (ThreeNode x y left middle right) =
      [show x ++ "," ++ show y] ++
      map ("  " ++) (prettyLines left) ++
      map ("  " ++) (prettyLines middle) ++
      map ("  " ++) (prettyLines right)

-- Function to pretty-print the tree in a horizontal format
-- Displays the tree more compactly
prettyPrintHorizontal :: (Show a) => Tree23 a -> String
prettyPrintHorizontal = unlines . prettyLines
  where
    prettyLines Nil = ["nil"]
    prettyLines (TwoNode x left right) =
      [show x] ++ indent "L: " (prettyLines left) ++ indent "R: " (prettyLines right)
    prettyLines (ThreeNode x y left middle right) =
      [show x ++ "," ++ show y] ++
      indent "L: " (prettyLines left) ++
      indent "M: " (prettyLines middle) ++
      indent "R: " (prettyLines right)
    indent prefix = map (prefix ++)

-- Example usage of the implemented functions
-- Demonstrates adding elements, pretty-printing, checking membership, and height calculation
main :: IO ()
main = do
  -- Create a sample tree by adding elements in sequence
  let tree = foldr add Nil [3, 10, 15, 20, 6, 18]
  putStrLn "Tree (Vertical Pretty Print):"
  putStrLn $ prettyPrintVertical tree
  putStrLn "Tree (Horizontal Pretty Print):"
  putStrLn $ prettyPrintHorizontal tree
  putStrLn $ "Height of Tree: " ++ show (height tree)
  putStrLn $ "Is 10 in Tree? " ++ show (member 10 tree)
  putStrLn $ "Is 7 in Tree? " ++ show (member 7 tree)