"""Day 1 Set 2 – Retail Banking Transaction Review."""
from datetime import datetime, timedelta
from time import perf_counter

def binary_search_count(a, target):
    lo,hi=0,len(a)-1; comparisons=0
    while lo<=hi:
        mid=(lo+hi)//2; comparisons+=1
        if a[mid]==target:return mid,comparisons
        comparisons+=1
        if a[mid]<target:lo=mid+1
        else:hi=mid-1
    return -1,comparisons

def insertion_sort(rows):
    a=rows[:]
    for i in range(1,len(a)):
        key=a[i]; j=i-1
        while j>=0 and a[j]["date"]>key["date"]:
            a[j+1]=a[j]; j-=1
        a[j+1]=key
    return a

def merge_sort(rows):
    if len(rows)<=1:return rows[:]
    m=len(rows)//2; l=merge_sort(rows[:m]); r=merge_sort(rows[m:])
    out=[];i=j=0
    while i<len(l) and j<len(r):
        if l[i]["date"]<=r[j]["date"]:out.append(l[i]);i+=1
        else:out.append(r[j]);j+=1
    return out+l[i:]+r[j:]

def duplicate_postings(rows):
    seen=set(); duplicates=[]
    for x in rows:
        key=(x["account"],round(x["amount"],2),x["merchant"],x["time"].replace(microsecond=0))
        if key in seen:duplicates.append(x["id"])
        seen.add(key)
    return duplicates

class Stack:
    def __init__(self):self.a=[]
    def push(self,x):self.a.append(x)
    def pop(self):return self.a.pop() if self.a else None
class Queue:
    def __init__(self):self.a=[];self.head=0
    def enqueue(self,x):self.a.append(x)
    def dequeue(self):
        if self.head>=len(self.a):return None
        x=self.a[self.head];self.head+=1;return x

def min_max_divide(a):
    if not a: return None
    if len(a)==1:return a[0],a[0]
    if len(a)==2:return (min(a),max(a))
    m=len(a)//2; x=min_max_divide(a[:m]);y=min_max_divide(a[m:])
    return min(x[0],y[0]),max(x[1],y[1])

def main():
    ids=list(range(100000))
    for target in (0,50000,99999,100001):
        idx,c=binary_search_count(ids,target); print("Binary",target,"index",idx,"comparisons",c)
    print("Linear worst comparisons:",len(ids),"Binary theoretical worst:",len(ids).bit_length())
    tx=[{"id":1,"date":"2026-12-01 09:00","amount":20},{"id":2,"date":"2026-12-01 09:00","amount":30},{"id":3,"date":"2026-12-02 10:00","amount":10}]
    print("Stable insertion:",[x["id"] for x in insertion_sort(tx)])
    print("Stable merge:",[x["id"] for x in merge_sort(tx)])
    d=[{"id":"T1","account":"A1","amount":50,"merchant":"SHOP","time":datetime(2026,1,1,10,0,1)},
       {"id":"T2","account":"A1","amount":50,"merchant":"SHOP","time":datetime(2026,1,1,10,0,1)}]
    print("Duplicate postings:",duplicate_postings(d))
    q=Queue();q.enqueue("case1");q.enqueue("case2");s=Stack();s.push("adjustment");print("Queue:",q.dequeue(),q.dequeue(),"Stack undo:",s.pop())
    values=[12,4,90,2,37,18];print("Min/max divide:",min_max_divide(values))
    assert binary_search_count([],1)[0]==-1 and duplicate_postings(d)==["T2"]
    assert min_max_divide([]) is None
    print("Tests: PASS")
if __name__=="__main__":main()
