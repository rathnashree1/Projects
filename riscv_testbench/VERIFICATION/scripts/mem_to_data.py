import os 
import shutil

# Open the file and add "," to the numbers and store it on the mem_dumpx.txt
f2 = open("mem_dump.txt")
lines = f2.read().splitlines()
f2 = open("mem_dumpx.txt","w")
for line in lines:
    f2.write(line + ",\n")
    #print(line)
f2.close()




# set the path as parent path
path_parent = os.getcwd()
os.chdir(path_parent)
print(path_parent)
# open file and keep the required lines from data.h
fname = './../../firmware/include/data.h' 
f = open(fname)
f_lines = f.read().splitlines()
output = []
for line in f_lines:
    if not 'uint32_t data[] = {' in line:
        output.append(line)
        print(output)
    elif line =='uint32_t data[] = {':
	break
f.close()


#if no data is there in the data.h file then we have to add unint64_t data[] ={ then we need to append the data from the mem_dumpx.txt
f = open(fname, 'w')
for each_line in output:
    f.write(each_line)
    f.write('\n')
f.write('uint32_t data[] = {\n')
f.close()



# read the mem_dumpx and append it to data.h
with open('mem_dumpx.txt') as fp:
    data2 = fp.read()
f1 = open(fname, 'a+')
f1.write(data2)
f1.write('0\n};\n#endif /* DATA_H */')
f1.close()



# delete mem_dumpx.txt
#os.remove("mem_dumpx.txt")
##print(os.getcwd())







