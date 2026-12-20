"""Day 2 Set 1 – E-Commerce Catalogue and Traffic Analysis."""
from collections import deque
class Node:
    def __init__(self,v):self.v=v;self.left=None;self.right=None
class BST:
    def __init__(self):self.root=None
    def insert(self,v):
        if not self.root:self.root=Node(v);return
        n=self.root
        while True:
            if v<n.v:
                if n.left:n=n.left
                else:n.left=Node(v);return
            else:
                if n.right:n=n.right
                else:n.right=Node(v);return
    def search(self,v):
        n=self.root
        while n:
            if n.v==v:return True
            n=n.left if v<n.v else n.right
        return False
    def inorder(self,n=None):
        n=self.root if n is None else n
        return (self.inorder(n.left) if n.left else [])+[n.v]+(self.inorder(n.right) if n.right else [])
def hash_table_demo():
    size=7;b=[[] for _ in range(size)]
    for sku in ("SKU-10","SKU-17","SKU-24"):
        idx=sum(map(ord,sku))%size;b[idx].append(sku)
    return b
def topo_bfs(g,start):
    indeg={v:0 for v in g}
    for u in g:
        for v in g[u]:indeg[v]=indeg.get(v,0)+1
    q=deque(v for v,d in indeg.items() if d==0);out=[]
    while q:
        u=q.popleft();out.append(u)
        for v in g.get(u,[]):
            indeg[v]-=1
            if indeg[v]==0:q.append(v)
    return out if len(out)==len(indeg) else None
def has_cycle(g):
    state={}
    def dfs(u):
        state[u]=1
        for v in g.get(u,[]):
            if state.get(v)==1:return True
            if state.get(v,0)==0 and dfs(v):return True
        state[u]=2;return False
    return any(state.get(v,0)==0 and dfs(v) for v in g)
def busiest_window(a,k):
    if k<=0 or len(a)<k:return None
    s=sum(a[:k]);best=s;idx=0
    for i in range(k,len(a)):
        s+=a[i]-a[i-k]
        if s>best:best=s;idx=i-k+1
    return idx, a[idx:idx+k], best/k
def pairs(a,target):
    i,j=0,len(a)-1;out=[]
    while i<j:
        s=a[i]+a[j]
        if s==target:out.append((a[i],a[j]));i+=1;j-=1
        elif s<target:i+=1
        else:j-=1
    return out
def main():
    tree=BST()
    for x in ["Books","Clothing","Electronics","Beauty","Grocery","Home","Sports","Toys","Garden","Music","Office","Shoes","Phones","Games","Travel"]:tree.insert(x)
    print("BST inorder:",tree.inorder());print("Search Phones:",tree.search("Phones"))
    print("Chained hash buckets:",hash_table_demo())
    g={"cart":["pricing"],"pricing":["inventory"],"inventory":["payment"],"payment":["shipping"],"shipping":[]}
    print("Deployment order:",topo_bfs(g,"cart"),"cycle:",has_cycle(g))
    cyclic={"A":["B"],"B":["C"],"C":["A"]};print("Circular dependency detected:",has_cycle(cyclic))
    rpm=[100+i%9 for i in range(24)];print("Busiest 3-hour window:",busiest_window(rpm,3))
    print("Gift-card pairs:",pairs([10,20,30,40,50,60],70))
    assert busiest_window([],3) is None and pairs([],70)==[]
    print("Tests: PASS")
if __name__=="__main__":main()