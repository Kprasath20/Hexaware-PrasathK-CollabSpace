"""Day 1 Set 1 – Retail Order Desk."""
from datetime import datetime, timedelta
from random import Random
from time import perf_counter

def linear_search(rows, order_id):
    for row in rows:
        if row["orderId"] == order_id:
            return row
    return None

def binary_search(rows, order_id):
    lo, hi = 0, len(rows) - 1
    while lo <= hi:
        mid = (lo + hi) // 2
        if rows[mid]["orderId"] == order_id: return rows[mid]
        if rows[mid]["orderId"] < order_id: lo = mid + 1
        else: hi = mid - 1
    return None

def bubble_sort_desc(values):
    a = values[:]
    for end in range(len(a)-1, 0, -1):
        for i in range(end):
            if a[i] < a[i+1]: a[i], a[i+1] = a[i+1], a[i]
    return a

def merge_sort_desc(a):
    if len(a) <= 1: return a[:]
    m = len(a)//2
    left, right = merge_sort_desc(a[:m]), merge_sort_desc(a[m:])
    out=[]; i=j=0
    while i<len(left) and j<len(right):
        if left[i] >= right[j]: out.append(left[i]); i+=1
        else: out.append(right[j]); j+=1
    return out+left[i:]+right[j:]

def duplicate_orders(rows):
    seen=set(); dup=[]
    for r in rows:
        minute=r["createdAt"].replace(second=0, microsecond=0)
        key=(r["customerId"], round(r["amount"],2), minute)
        if key in seen: dup.append(r["orderId"])
        seen.add(key)
    return dup

class Stack:
    def __init__(self): self._items=[]
    def push(self,x): self._items.append(x)
    def pop(self): return self._items.pop() if self._items else None
    def is_empty(self): return not self._items

class Queue:
    def __init__(self): self._items=[]; self._head=0
    def enqueue(self,x): self._items.append(x)
    def dequeue(self):
        if self._head == len(self._items): return None
        x=self._items[self._head]; self._head+=1
        if self._head > 32 and self._head*2 > len(self._items):
            self._items=self._items[self._head:]; self._head=0
        return x

def greedy_change(amount, denominations):
    result=[]
    for d in sorted(denominations, reverse=True):
        q, amount=divmod(amount,d); result += [d]*q
    return result if amount==0 else None

def optimal_change(amount, denominations):
    dp=[None]*(amount+1); dp[0]=[]
    for x in range(1,amount+1):
        for d in denominations:
            if d<=x and dp[x-d] is not None:
                candidate=dp[x-d]+[d]
                if dp[x] is None or len(candidate)<len(dp[x]): dp[x]=candidate
    return dp[amount]

def main():
    rows=[{"orderId":i,"customerId":i%80,"amount":float((i*17)%500+10),
           "createdAt":datetime(2026,12,1)+timedelta(minutes=i)} for i in range(50000)]
    t=perf_counter(); linear_search(rows,49999); linear_ms=(perf_counter()-t)*1000
    t=perf_counter(); binary_search(rows,49999); binary_ms=(perf_counter()-t)*1000
    print("Search 50,000 rows (ms): linear=%.3f binary=%.3f"%(linear_ms,binary_ms))
    amounts=[r["amount"] for r in rows[:10000]]
    t=perf_counter(); bubble_sort_desc(amounts[:500]); bubble_ms=(perf_counter()-t)*1000
    t=perf_counter(); merge_sort_desc(amounts); merge_ms=(perf_counter()-t)*1000
    t=perf_counter(); sorted(amounts,reverse=True); builtin_ms=(perf_counter()-t)*1000
    print("Sort timings: bubble(500)=%.3fms merge(10000)=%.3fms built-in(10000)=%.3fms"%(bubble_ms,merge_ms,builtin_ms))
    sample=[{"orderId":1,"customerId":7,"amount":100,"createdAt":datetime(2026,1,1,10,0,5)},
            {"orderId":2,"customerId":7,"amount":100,"createdAt":datetime(2026,1,1,10,0,55)}]
    print("Duplicate order IDs:", duplicate_orders(sample))
    st=Stack(); st.push("edit-A"); st.push("edit-B"); print("Undo:",st.pop())
    q=Queue(); [q.enqueue(x) for x in ("O1","O2","O3")]; print("Dispatch:",q.dequeue(),q.dequeue())
    print("Greedy 6 with [1,3,4]:",greedy_change(6,[1,3,4]),"optimal:",optimal_change(6,[1,3,4]))
    assert binary_search([],1) is None and linear_search([],1) is None
    assert duplicate_orders(sample)==[2]
    assert optimal_change(6,[1,3,4]) == [3,3]
    print("Tests: PASS")
if __name__=="__main__": main()
