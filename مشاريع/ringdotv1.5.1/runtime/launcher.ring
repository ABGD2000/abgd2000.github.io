projectPath = "."
if len(sysargv()) > 1 projectPath = sysargv()[2] ok
load "ringdot_core.ring"
projFile = projectPath + "/project.ringdot"
if fexists(projFile) load projFile ok
resFile = projectPath + "/assets/resources.game.resources"
if fexists(resFile) GlobalObj.callvar("resdb").loadFile(resFile) ok
load projectPath + "/main.ring"
