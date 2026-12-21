#!/bin/bash
country_name=${1}
rerun=${2:-false}

if [$# -lt 1]; then
  echo "provide country parameter"
  exit 1
fi

if ["$rerun" = "true"]; then 
  rerun_flag="--rerun"
fi

script_dir=$(dirname "$(realpath "$0")")
echo "The script is located in: $SCRIPT_DIR"

if [hostname = ""]; then 
  env=sit
  source  $env/path/env.properties
elif [hostname = ""]; then
  env=dev
  source  $env/path/env.properties
elif [hostname = ""]; then
  env=prod
  source  $env/path/env.properties

pyspark_jobs=$script_dir
export SPARK_MAJOR_VERSION=3
export PYSPARK_PYTHON=/bin/python3.11
export PYSPARK_DRIVER_PYTHON=/bin/python3.11
export PYTHON_VERSION=$(which python 2>$1)
export SPARK_VERSION=$(spark-submit --version 2>&1)

echo spark3-submit --conf spark.pyspark.python=$PYSPARK_PYTHON --conf spark.pyspark.driver.python=$Pyspark_driver_python --conf spark.kerberos.keytab=$KEY_TAB_PATH --conf spark.kerberos.principal=$REALM --conf spark.sql.warehouse.dir=$HAAS_PATH $pyspark_jobs/Tdm_Einv_Pstg.py --country_name $country_name --HAAS_Path "$HAAS_Path"
  --conf spark.pyspark.python="$PYSPARK_PYTHON" \
  --conf spark.pyspark.driver="PYSPARK_DRIVER_PYTHON" \
  --conf spark.kerberos.keytab="$KEY_TAB_PATH" \
  --conf spark.kerberos.principal="$REALM" \
  --conf spark.sql.warehouse.dir="$HAAS_PATH"\
  "$pyspark_jobs/main_python_job.py" \
  --country_name "$country_name" --HAAS_PATH "$HAAS_PATH" \
  --Environment "$env" $rerun_flag


  exit 0



  
