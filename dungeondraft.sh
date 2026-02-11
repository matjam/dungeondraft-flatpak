#\!/bin/bash
export LD_LIBRARY_PATH=/app/lib:/app/dungeondraft/data_Dungeondraft/Mono/lib:${LD_LIBRARY_PATH}
cd /app/dungeondraft
exec ./Dungeondraft.x86_64 "$@"
