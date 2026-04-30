function CellStr=StructTransCell(Struct)

for i=1:length(Struct)
    CellStr{i}=Struct(i);
end