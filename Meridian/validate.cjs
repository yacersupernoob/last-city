const fs=require("fs"),g=require("gltf-validator");
(async()=>{for(const file of fs.readdirSync('GLB')){
const r=await g.validateBytes(new Uint8Array(fs.readFileSync('GLB/'+file)),{maxIssues:10000});
console.log(file,r.issues.numErrors,r.issues.numWarnings,[...new Set(r.issues.messages.filter(m=>m.severity<2).map(m=>m.code))])
}})()
