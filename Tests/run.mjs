import fs from "node:fs"
import assert from "node:assert/strict"
import { LuauState } from "luau-web"
import { decode } from "../Tools/vrtx.mjs"

const state=await LuauState.createAsync({print:console.log})
try {
    const lib=decode(fs.readFileSync("dist/Twill.vrtx"))
    const demo=decode(fs.readFileSync("dist/Twill-Demo.vrtx"))
    assert.deepEqual(lib,demo.slice(0,2))
    assert.equal(lib.length,2)
    assert.equal(lib[1].type,"ModuleScript")
    assert.equal(demo[3].type,"LocalScript")
    const moduleText=lib[1].props.Source[1],demoText=demo[3].props.Source[1]
    assert.equal(lib[0].type,"ReplicatedStorage")
    assert.equal(lib[1].parent,0)
    assert.equal(lib[1].props.Name[1],"Twill")
    assert.equal(moduleText,fs.readFileSync("ReplicatedStorage/Twill.luau","utf8"))
    assert.equal(demo[2].type,"StarterPlayerScripts")
    assert.equal(demo[3].parent,2)
    assert.equal(demo[3].props.Name[1],"TwillDemo")
    assert.equal(demoText,fs.readFileSync("StarterPlayerScripts/TwillDemo.client.luau","utf8"))
    state.loadstring(moduleText,"Twill",true)
    state.loadstring(demoText,"Demo",true)
    const playground = decode(fs.readFileSync("dist/Twill-Playground.vrtx"))
    assert.deepEqual(playground.slice(0,3),demo.slice(0,3))
    assert.deepEqual(playground.slice(4),demo.slice(4))
    assert.equal(playground[3].type,"LocalScript")
    assert.equal(playground[3].parent,2)
    assert.equal(playground[3].props.Name[1],"TwillPlayground")
    const playgroundText = playground[3].props.Source[1]
    assert.equal(playgroundText,fs.readFileSync("StarterPlayerScripts/TwillPlayground.client.luau","utf8"))
    state.loadstring(playgroundText,"Playground",true)
    const tests=["suite","playground"].map(name=>fs.readFileSync(`Tests/${name}.luau.test`,"utf8")).join("\n")
      .replace("includePlayground()",()=>"do\n"+playgroundText+"\nend")
      .replace("includeModule()",()=>"(function()\n"+moduleText+"\nend)()")
      .replace("includeDemo()",()=>"do\n"+demoText+"\nend")
    await state.loadstring(tests,"suite",true)()
} finally {
    state.destroy()
}
