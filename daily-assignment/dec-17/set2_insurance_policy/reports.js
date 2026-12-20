const d=db.getSiblingDB("DailyAssignment");d.claimNotes.drop();
d.claimNotes.insertMany([
 {claimId:1,status:"Closed",damageCategory:"Accident",claimDate:new Date("2026-06-01"),settlementDate:new Date("2026-06-10")},
 {claimId:2,status:"Open",damageCategory:"Medical",claimDate:new Date("2026-07-01"),settlementDate:null},
 {claimId:3,status:"Closed",damageCategory:"Accident",claimDate:new Date("2026-08-01"),settlementDate:new Date("2026-08-05")},
 {claimId:4,status:"Pending",damageCategory:"Flood",claimDate:new Date("2026-08-04"),settlementDate:null}
]);
print("Claims per status");printjson(d.claimNotes.aggregate([{$group:{_id:"$status",count:{$sum:1}}},{$sort:{count:-1}}]).toArray());
print("Average settlement days");printjson(d.claimNotes.aggregate([{$match:{settlementDate:{$type:"date"}}},{$project:{days:{$dateDiff:{startDate:"$claimDate",endDate:"$settlementDate",unit:"day"}}}},{$group:{_id:null,averageDays:{$avg:"$days"}}}]).toArray());
print("Top damage categories");printjson(d.claimNotes.aggregate([{$group:{_id:"$damageCategory",count:{$sum:1}}},{$sort:{count:-1}},{$limit:3}]).toArray());
