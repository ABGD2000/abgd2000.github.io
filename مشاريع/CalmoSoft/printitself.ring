load "stdlib.ring"

fileName = filename()
fp = fopen(fileName,"r")
while not feof(fp)
      see Readline(fp)
end
fclose(fp)
