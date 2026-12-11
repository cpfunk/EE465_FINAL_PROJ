for i in {1..3}; do
    SH_SCRIPT="./syn/scripts/run.sh"
    if [ -f "$SH_SCRIPT" ]; then
        bash $SH_SCRIPT "$i" &
        pids+=("$!")
        echo "Launched Step $i (PID: $!)"
    else
        echo "Warning: Script $SH_SCRIPT not found. Skipping."
    fi
done

echo "---- JOBS LAUNCHED ----"
jobs -l

wait

echo "SCRIPT 1-3 FINISHED"