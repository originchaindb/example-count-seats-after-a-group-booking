# Count seats after a group booking

**Planetarium** · [Watch the animated Workbench lesson](https://originchaindb.com/university/#2905) · [Market Store](https://originchaindb.com/university/animated/market-store/index.html#count-seats-after-a-group-booking)

**Can ten friends sit in the same show?** A school group wants to see the Moon show. The room size sounds large, but thirty seats already have names on them.

Picture forty dots on a plan. Colour the booked seats first. The dots left over are the seats we can offer.

## Get the project

Use Python 3.12. The included sample is fictional. You can start with the offline preview without credentials.

```sh
git clone https://github.com/originchaindb/example-count-seats-after-a-group-booking.git
cd example-count-seats-after-a-group-booking
python3 -m venv .venv
source .venv/bin/activate
python run.py --check
```

On Windows activate the environment with `.venv\Scripts\Activate.ps1`. The preview uses SQLite in memory. For the actual OriginChainDB exercise, continue below.

## Sample data

The editable input is [sample.json](sample.json). Each row has a unique `id`.

| id | seats | booked |
| --- | --- | --- |
| Stars | 60 | 49 |
| Moon | 40 | 30 |
| Orbit | 35 | 33 |

## Connect OriginChainDB

1. Create or choose a **development** database in [OriginChainDB](https://originchaindb.com/). Open **Connect** and copy its complete HTTPS database URL. Use a database access token that can create, insert into and read the sample table. Leave production data out of the exercise.
2. In a Bash or Zsh terminal, install the [Python SDK](https://github.com/originchaindb/originchaindb-python) and set the connection for this session. Paste the token at the hidden prompt. Keep it out of files and source control.

```sh
python -m pip install -r requirements.txt
export OC_URL='https://replace-with-the-database-address-from-Connect'
printf 'Database token > '
read -rs OC_TOKEN
echo
export OC_TOKEN
python run.py --live --load --check
```

3. The first load creates `unishop.shows` and inserts the sample. Rerun with `python run.py --live --check` to read it without loading again. If a load fails partway, inspect that table first and start the exercise in a fresh sandbox. The script never drops an existing table.
4. To follow along in Workbench instead, open SQL and run [workbench.sql](workbench.sql) one statement at a time. Skip CREATE and INSERT if the sample already exists.

## Read the results

### 1. Inspect the data

```sql
SELECT id, seats, booked
FROM unishop.shows
ORDER BY id;
```

Find Moon and read the two numbers together. The seats column includes the people who have already booked.

### 2. Answer the question

```sql
SELECT id, seats - booked AS spare
FROM unishop.shows
WHERE id = 'Moon';
```

Subtract booked from seats. Ten places remain, exactly enough for our group at this moment.

```json
[
  {
    "id": "Moon",
    "spare": 10
  }
]
```

[expected.json](expected.json) contains both results captured on OriginChainDB. The check compares row values and counts without requiring a particular display order.


## Try a change

Try adding a teacher to the group. A count helps you decide, but it does not reserve a seat.

Edit a local copy of `sample.json` and run `python run.py`. Leave off `--check` when you change the input. For a new connected run, use a fresh development database. Clear the terminal variables when you finish with `unset OC_TOKEN OC_URL`.
