"""Day 2 Set 3 – Logistics Network and Delivery Windows."""
from collections import deque
class Node:
    def __init__(self,x):self.x=x;self.l=None;self.r=None
class BST:
    def __init__(self):self.root=None
    def insert(self,x):
        if self.root is None:self.root=Node(x);return
        n=self.root
        while True:
            if x<n.x:
                if n.l:n=n.l
                else:n.l=Node(x);return
            else:
                if n.r:n=n.r
                else:n.r=Node(x);return
    def search(self,x):
        n=self.root
        while n:
            if n.x==x:return True
            n=n.l if x<n.x else n.r
        return False
    def height(self,n=None):
        # Public call starts at root; recursive calls use a private helper so
        # a leaf's missing child is not mistaken for a request to restart.
        def _height(node):
            return 0 if node is None else 1+max(_height(node.l),_height(node.r))
        return _height(self.root if n is None else n)
def duplicate_scans(scans):
    seen=set();out=[]
    for tracking,hub in scans:
        k=(tracking,hub)
        if k in seen:out.append(k)
        seen.add(k)
    return out
def shortest(g,s,e):
    q=deque([(s,[s])]);seen={s}
    while q:
        u,p=q.popleft()
        if u==e:return p
        for v in g.get(u,[]):
            if v not in seen:seen.add(v);q.append((v,p+[v]))
    return None
def reachable(g,s):
    seen=set();stack=[s]
    while stack:
        u=stack.pop()
        if u not in seen:
            seen.add(u);stack.extend(g.get(u,[]))
    return sorted(seen)
def best_window(a,k=4):
    if len(a)<k:return None
    total=sum(a[:k]);best=total;start=0
    for i in range(k,len(a)):
        total+=a[i]-a[i-k]
        if total>best:best=total;start=i-k+1
    return start,a[start:start+k],best/k
def palindrome_route(s):
    chars=[c.lower() for c in s if c.isalnum()]
    i,j=0,len(chars)-1
    while i<j:
        if chars[i]!=chars[j]:return False
        i+=1;j-=1
    return True
def main():
    t=BST()
    for h in ["H05","H03","H07","H02","H04","H06","H08"]:t.insert(h)
    print("Hub BST height:",t.height(),"search H04:",t.search("H04"))
    print("Duplicate scans:",duplicate_scans([("PK1","H1"),("PK1","H2"),("PK1","H1")]))
    g={"H1":["H2","H3"],"H2":["H4"],"H3":["H4","H5"],"H4":["H6"],"H5":["H7"],"H6":["H8"],"H7":["H8"],"H8":[],"H9":["H10"],"H10":[]}
    print("Adjacency list:",g);print("Fewest-hop route H1-H8:",shortest(g,"H1","H8"));print("Reachable from H1:",reachable(g,"H1"))
    print("Best 4-hour window:",best_window([10,20,15,30,40,25,35,20]))
    print("Palindrome route:",palindrome_route("H1-H2-H3-H2-H1"))
    assert shortest({}, "A","B") is None and best_window([],4) is None
    assert duplicate_scans([])==[] and palindrome_route("A-B-A")
    print("Tests: PASS")
if __name__=="__main__":main()
