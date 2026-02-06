#!/bin/bash
#
# v1.0
#
# v1.0 - Initial release
#
# It's assumed that script is run from tcl subdirectory
#
#-------------------------Parameters of the script------------------------
#
# If DBG=1, project contains debug cores, thus file pre_synth_hooks/data_obj.tcl must exist
# Otherwise project does not have debug cores and no MARK_DEBUG directives inserted
DBG=1
# If VERBOSE=1 script prints some debug information
VERBOSE=0
# If KC705=0 project generated for KCU116
KC705=0

rm ../src/constr/eth_dev.xdc
rm ../ip_gen/ip_gen.tcl
rm ../pre_synth_hooks/data_obj.tcl

if [[ "${KC705}" -eq 1 ]]
  then
    cp ../backup/eth_dev_kc705.xdc ../src/constr/eth_dev.xdc
    cp ../backup/ip_gen_kc705.tcl ../ip_gen/ip_gen.tcl
    cp ../backup/data_obj_kc705.tcl ../pre_synth_hooks/data_obj.tcl
    sed -i "s/^[ ]*set.*FPGA_name.*/set FPGA_name \"xc7k325tffg900-2\" \r/g" ./create_vivado_prj_v44.tcl
    sed -i "s/^[ ]*set.*TopFileFull[ ]*\[glob.*/set TopFileFull \[glob -type f -path \$\{SrcDir\}\/ \*\{kc705_top\.v\}\*\] \r/g" ./create_vivado_prj_v44.tcl
  else
    cp ../backup/eth_dev_kcu116.xdc ../src/constr/eth_dev.xdc
    cp ../backup/ip_gen_kcu116.tcl ../ip_gen/ip_gen.tcl
    cp ../backup/data_obj_kcu116.tcl ../pre_synth_hooks/data_obj.tcl
    sed -i "s/^[ ]*set.*FPGA_name.*/set FPGA_name \"xcku5p-ffvb676-2-e\" \r/g" ./create_vivado_prj_v44.tcl
    sed -i "s/^[ ]*set.*TopFileFull[ ]*\[glob.*/set TopFileFull \[glob -type f -path \$\{SrcDir\}\/ \*\{kcu116_top\.v\}\*\] \r/g" ./create_vivado_prj_v44.tcl
fi
# 
#
# List of files where MARK_DEBUG needs to be checked, path is relative to src directory
if [[ "${DBG}" -eq 1 ]]
  then
    cat ../pre_synth_hooks/data_obj.tcl | grep list_of_files | sed 's|.*\=\(.*\)|\1|' > tmp1.txt
    list_of_files=$(sed 's/\r$//g' tmp1.txt)
    rm ./tmp1.txt	
  else
    list_of_files=""
fi

printf "%s\n" "-----------List_of_files in adjust script----------"
printf "%s\n" "$list_of_files"

IFS=' ' read -r -a files_array <<< "$list_of_files"

# Correct absolute paths when moving project between Windows and Linux
find ../src -type f -exec sed -i 's!z:/work/projects!/home/user/work/vivado!g' {} \;

# Remove all MARK_DEBUG 
find ../src -type f -exec sed -i 's!(\*MARK_DEBUG[ ]*=.*\*)[ ]*!!g' {} \;

# Remove lines 1,2,
# Remove all empty lines
#
if [[ "${DBG}" -eq 1 ]]
  then
    sed '1,3d ; x ; /^[[:space:]]*$/d' ../pre_synth_hooks/data_obj.tcl > test.txt
  else
    # Create dummy file - write there some string which may not appear in real file
    echo "))))))))" > test.txt
fi
#
# Remove all lines starting with #
sed '/^\#/d' test.txt > test2.txt
# Remove all lines containing only one "
sed '/^[[:space:]]*\"[[:space:]]*$/d' test2.txt > test3.txt
# Cut all data before "
sed 's!^.*\"!!g' test3.txt > test40.txt
# Cut all data before /
sed 's!^.*\/!!g' test40.txt > test4.txt
# Remove all brackets and *
sed 's![\[\]\*]!!g' test4.txt > test5.txt
# Remove all leading spaces or tabs
sed 's!^[[:space:]]*!!g' test5.txt > test6.txt


i=0

cat test6.txt | while read fileline
do
	# Remove end of line
	var1=$(sed 's/[\n\r]//g' <<<"$fileline")
	# Remove extra spaces (sometimes they still in the string
	var2=$(sed 's/[[:space:]]*//g' <<<"$var1")

	if [[ "${VERBOSE}" -eq 1 ]]
          then
	    echo "$var2"
	fi

# Search for all files
#        find ../src -type f -exec sed -i "/^[ ]*\(reg\|wire\).*$var2[ ,;]/s/^/(\*MARK_DEBUG = \"true\"\*) /" {} \;
# Search for the files specified in files_array
  for element in "${files_array[@]}"
  do
    sed -i "/^[ ]*\(reg\|wire\|input\|output\).*$var2[ ,;]/s/^/(\*MARK_DEBUG = \"true\"\*) /" ../src/${element} 
  done
done

# Remove all temporary files
rm ./test*.txt
