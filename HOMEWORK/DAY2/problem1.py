#Binary Search Tree
class Node:
    def __init__(self, value):
        self.value = value
        self.left = None
        self.right = None

def insert(root, value):
    if root is None:
        return Node(value)
    if value < root.value:
        root.left = insert(root.left, value)
    elif value > root.value:
        root.right = insert(root.right, value)
    return root

def inorder(root):
    if root:
        inorder(root.left)
        print(root.value, end=" ")
        inorder(root.right)

def preorder(root):
    if root:
        print(root.value, end=" ")
        preorder(root.left)
        preorder(root.right)

def postorder(root):
    if root:
        postorder(root.left)
        postorder(root.right)
        print(root.value, end=" ")

def search(root, value):
    if root is None:
        return False
    if root.value == value:
        return True
    if value < root.value:
        return search(root.left, value)
    return search(root.right, value)

root = None
for value in [50, 30, 70, 20, 40, 60, 80]:
    root = insert(root, value)
print("Inorder:"); inorder(root)
print("\nPreorder:"); preorder(root)
print("\nPostorder:"); postorder(root)
print("\nSearch 60:", search(root, 60))
