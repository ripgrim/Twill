import { mkdirSync, mkdtempSync, readFileSync, rmSync, writeFileSync } from "node:fs"
import { execFileSync } from "node:child_process"
import { tmpdir } from "node:os"
import { join } from "node:path"
import { zstdCompressSync } from "node:zlib"
import assert from "node:assert/strict"
import { encodePayload,decode } from "./vrtx.mjs"

mkdirSync("dist",{recursive:true})
const rows = []
function add(type,parent=-1,props={}) {
    return rows.push({type,parent,props,attrs:{}})-1
}
function compress(raw) {
    const cli = process.env.VRTX_CLI
    if (!cli) return Buffer.concat([Buffer.from("VRTX\x0a"),zstdCompressSync(raw)])
    const dir = mkdtempSync(join(tmpdir(),"twill-"))
    try {
        const input = join(dir,"place.raw")
        const output = join(dir,"place.vrtx")
        writeFileSync(input,raw)
        execFileSync(cli,["compress",input,"10",output],{stdio:"inherit"})
        return readFileSync(output)
    } finally {
        rmSync(dir,{recursive:true,force:true})
    }
}
function pack(name) {
    const bytes=compress(encodePayload(rows))
    assert.deepEqual(decode(bytes),rows)
    writeFileSync("dist/"+name,bytes)
    console.log(name,bytes.length,"bytes")
}
const source=readFileSync("ReplicatedStorage/Twill.luau","utf8")
assert(source.includes(readFileSync("LICENSE","utf8").trim()))
add("ModuleScript",add("ReplicatedStorage"),{Name:[4,"Twill"],Source:[4,source]})
pack("Twill.vrtx")
const moduleCount = rows.length
for (const example of ["Demo","Playground"]) {
    rows.length = moduleCount
    const name = "Twill"+example
    const script = readFileSync(`StarterPlayerScripts/${name}.client.luau`,"utf8")
    add("LocalScript",add("StarterPlayerScripts"),{Name:[4,name],Source:[4,script]})
    const world=add("Workspace")
    add("Part",world,{Name:[4,"Floor"],Anchored:[1,true],Size:[6,[80,1,80]],CFrame:[9,[0,-0.5,0]],Color:[10,[0.25,0.25,0.375]]})
    add("SpawnLocation",world,{Anchored:[1,true],Size:[6,[8,0.25,8]],CFrame:[9,[0,0,0]],Color:[10,[0.5,0.5,0.75]]})
    pack(`Twill-${example}.vrtx`)
}
