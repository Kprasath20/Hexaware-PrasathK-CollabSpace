"""Day 1 Set 3 – Hospital Appointment Desk."""
from datetime import datetime
from time import perf_counter

def linear_search(rows,pid):
    for r in rows:
        if r["patient_id"]==pid:return r
    return None
def binary_search(rows,pid):
    lo,hi=0,len(rows)-1
    while lo<=hi:
        m=(lo+hi)//2
        if rows[m]["patient_id"]==pid:return rows[m]
        if rows[m]["patient_id"]<pid:lo=m+1
        else:hi=m-1
    return None
def selection_sort(rows):
    a=rows[:]; swaps=0
    for i in range(len(a)):
        best=i
        for j in range(i+1,len(a)):
            if (a[j]["urgency"],a[j]["arrival"])>(a[best]["urgency"],a[best]["arrival"]):best=j
        if best!=i:a[i],a[best]=a[best],a[i];swaps+=1
    return a,swaps
def quick_sort(rows):
    if len(rows)<=1:return rows[:]
    pivot=rows[len(rows)//2];key=lambda x:(x["urgency"],x["arrival"])
    return quick_sort([x for x in rows if key(x)>key(pivot)])+[x for x in rows if key(x)==key(pivot)]+quick_sort([x for x in rows if key(x)<key(pivot)])
def double_bookings(rows):
    seen=set();out=[]
    for r in rows:
        k=(r["patient"],r["slot"])
        if k in seen:out.append(k)
        seen.add(k)
    return out
class Stack:
    def __init__(self):self.a=[]
    def push(self,x):self.a.append(x)
    def pop(self):return self.a.pop() if self.a else None
class Queue:
    def __init__(self):self.a=[];self.i=0
    def enqueue(self,x):self.a.append(x)
    def dequeue(self):
        if self.i==len(self.a):return None
        x=self.a[self.i];self.i+=1;return x
def max_appointments(intervals):
    # Weighted interval scheduling: maximize number of non-overlapping appointments.
    a=sorted(intervals,key=lambda x:x[1]); n=len(a); dp=[0]*(n+1)
    for i in range(1,n+1):
        start,end=a[i-1]
        prev=0
        for j in range(i-1,0,-1):
            if a[j-1][1]<=start:prev=j;break
        dp[i]=max(dp[i-1],1+dp[prev])
    return dp[n]
def main():
    patients=[{"patient_id":i} for i in range(20000)]
    t=perf_counter()
    for i in range(1000):linear_search(patients,19999-i)
    print("1000 linear lookups ms:",round((perf_counter()-t)*1000,2))
    t=perf_counter()
    for i in range(1000):binary_search(patients,19999-i)
    print("1000 binary lookups ms:",round((perf_counter()-t)*1000,2))
    apps=[{"urgency":3,"arrival":2},{"urgency":5,"arrival":1},{"urgency":3,"arrival":1}]
    ss,swaps=selection_sort(apps);print("Selection order:",ss,"swaps:",swaps)
    print("Quick order:",quick_sort(apps))
    print("Double bookings:",double_bookings([{"patient":"P1","slot":"9AM"},{"patient":"P1","slot":"9AM"}]))
    q=Queue();q.enqueue("walk-in-1");s=Stack();s.push("patient-P1");print("Token:",q.dequeue(),"recent:",s.pop())
    slots=[(1,3),(2,5),(4,6),(6,8),(5,9)]
    print("Maximum compatible appointments:",max_appointments(slots))
    assert binary_search([],1) is None and double_bookings([])==[]
    assert max_appointments([])==0
    print("Tests: PASS")
if __name__=="__main__":main()