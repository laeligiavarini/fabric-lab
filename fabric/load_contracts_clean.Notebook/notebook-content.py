# Fabric notebook source

# METADATA ********************

# META {
# META   "kernel_info": {
# META     "name": "synapse_pyspark"
# META   },
# META   "dependencies": {
# META     "lakehouse": {
# META       "default_lakehouse": "a63ca1ad-3c78-42a3-9b89-8f20d9a38ecc",
# META       "default_lakehouse_name": "contracts_lh",
# META       "default_lakehouse_workspace_id": "f11d43e5-1e5b-49f0-88e6-58fc05bed60b",
# META       "known_lakehouses": [
# META         {
# META           "id": "a63ca1ad-3c78-42a3-9b89-8f20d9a38ecc"
# META         }
# META       ]
# META     }
# META   }
# META }

# CELL ********************

df = (spark.read
      .option("header", True)
      .option("multiLine", True)
      .option("escape", '"')
      .csv("Files/contracts.csv"))

df.write.mode("overwrite").saveAsTable("contracts_clean")
print(df.count())

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }
