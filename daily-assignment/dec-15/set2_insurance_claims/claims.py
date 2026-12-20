"""Day 2 Set 2 – Insurance Claims Processing."""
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
    def walk(self,order):
        out=[]
        def go(n):
            if not n:return
            if order=="pre":out.append(n.x)
            go(n.l)
            if order=="in":out.append(n.x)
            go(n.r)
            if order=="post":out.append(n.x)
        go(self.root);return out
def norm(s):return "".join(s.lower().split())
def duplicates(records):
    seen=set();out=[]
    for claim,policy,date in records:
        k=(norm(policy),date)
        if k in seen:out.append(claim)
        seen.add(k)
    return out
def bfs(g,start,end):
    q=deque([(start,[start])]);seen={start}
    while q:
        u,path=q.popleft()
        if u==end:return path
        for v in g.get(u,[]):
            if v not in seen:seen.add(v);q.append((v,path+[v]))
    return None
def dfs_reachable(g,start):
    seen=set()
    def go(u):
        if u in seen:return
        seen.add(u)
        for v in g.get(u,[]):go(v)
    go(start);return sorted(seen)
def longest_run_over_100(values):
    best=cur=0
    for x in values:
        cur=cur+1 if x>100 else 0;best=max(best,cur)
    return best
def merge_sorted(a,b):
    i=j=0;o=[]
    while i<len(a) and j<len(b):
        if a[i]<=b[j]:o.append(a[i]);i+=1
        else:o.append(b[j]);j+=1
    return o+a[i:]+b[j:]
def main():
    t=BST()
    for x in [50,30,70,20,40,60,80]:t.insert(x)
    print("BST inorder:",t.walk("in"),"preorder:",t.walk("pre"),"postorder:",t.walk("post"),"search 60:",t.search(60))
    rec=[("C1","POL 100","2026-12-01"),("C2","pol100","2026-12-01")]
    print("Duplicate/near duplicate claims:",duplicates(rec))
    g={"Registration":["Assessment"],"Assessment":["Surveyor"],"Surveyor":["Settlement"],"Settlement":[]}
    print("Shortest approval path:",bfs(g,"Registration","Settlement"),"reachable:",dfs_reachable(g,"Registration"))
    print("Longest consecutive days >100:",longest_run_over_100([80,110,120,130,90,140,150]))
    print("Merged regional claim IDs:",merge_sorted([1,3,5,8],[2,4,6,7]))
    assert duplicates([])==[] and bfs({}, "A","B") is None
    assert longest_run_over_100([])==0 and merge_sorted([],[])==[]
    print("Tests: PASS")
if __name__=="__main__":main()
