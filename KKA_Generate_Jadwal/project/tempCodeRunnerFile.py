import sys
import pandas as pd

# Fungsi untuk membaca data jadwal dari file Excel
def read_jadwal_from_excel(file_name):
    df = pd.read_excel(file_name)
    df.columns = df.columns.str.strip()  # Menghapus spasi di nama kolom
    variables = {}
    
    for _, row in df.iterrows():
        matkul = row['Matkul']
        kelas = row['Kelas']
        hari = row['Hari']
        jam = row['Jam']
        dosen = row['Dosen']

        jadwal = f"{hari} {jam}"

        if matkul not in variables:
            variables[matkul] = []

        variables[matkul].append((kelas, jadwal, dosen))
    
    return variables

# Fungsi untuk filter domain berdasarkan preferensi waktu dan dosen
def filter_domain_by_constraints(variables, time_constraints, dosen_constraints):
    filtered_variables = {}
    for matkul, jadwals in variables.items():
        filtered_variables[matkul] = [
            jadwal for jadwal in jadwals
            if (
                all(time not in jadwal[1] for time in time_constraints) and
                jadwal[2] not in dosen_constraints  # Hindari dosen tertentu
            )
        ]
    return filtered_variables

# Fungsi untuk mengecek apakah dua jadwal bentrok
def is_no_conflict(jadwal1, jadwal2):
    hari1, waktu1 = jadwal1.split(' ')
    hari2, waktu2 = jadwal2.split(' ')

    if hari1 == hari2:  # Jika hari sama, cek waktu
        waktu1_start, waktu1_end = waktu1.split('-')
        waktu2_start, waktu2_end = waktu2.split('-')

        # Bentrok jika ada overlap waktu
        if waktu1_start < waktu2_end and waktu2_start < waktu1_end:
            return False
    return True

# Fungsi untuk menghitung jumlah perbedaan signifikan antara dua solusi
def calculate_significant_difference(solution1, solution2):
    diff = 0
    for var in solution1:
        if var in solution2 and solution1[var] != solution2[var]:
            diff += 1
    return diff

# Fungsi backtracking dengan forward checking, MRV, dan validasi solusi unik
def csp_backtracking_with_forward_checking(assignment, variables, domains, solutions, solutions_set, min_diff=3, max_solutions=10):
    if len(solutions) >= max_solutions:  # Batasi jumlah solusi
        return

    if len(assignment) == len(variables):
        solution_tuple = tuple(sorted(assignment.items()))
        if solution_tuple not in solutions_set:
            # Pastikan solusi ini berbeda secara signifikan dengan semua solusi sebelumnya
            if all(calculate_significant_difference(assignment, sol) >= min_diff for sol in solutions):
                solutions_set.add(solution_tuple)
                solutions.append(assignment.copy())
        return

    # Pilih variabel dengan domain terkecil (MRV)
    unassigned_var = min(
        (v for v in variables if v not in assignment),
        key=lambda var: len(domains[var])
    )

    for value in domains[unassigned_var]:
        if all(is_no_conflict(value, assignment[other_var]) for other_var in assignment):
            assignment[unassigned_var] = value

            updated_domains = {v: domains[v][:] for v in domains}
            for other_var in variables:
                if other_var != unassigned_var and other_var not in assignment:
                    updated_domains[other_var] = [
                        v for v in updated_domains[other_var] if is_no_conflict(value, v)
                    ]

            if all(len(updated_domains[v]) > 0 for v in variables if v not in assignment):
                csp_backtracking_with_forward_checking(assignment, variables, updated_domains, solutions, solutions_set, min_diff, max_solutions)

            del assignment[unassigned_var]

# Parse argumen dari PHP
file_name = sys.argv[1]
dosen_constraints = sys.argv[2].split(",") if sys.argv[2] else []
time_constraints = sys.argv[3].split(",") if sys.argv[3] else []

# Debugging: Periksa filter yang diterima
print(f"Dosen Constraints: {dosen_constraints}")
print(f"Time Constraints: {time_constraints}")

variables = read_jadwal_from_excel(file_name)

# Filter domain berdasarkan preferensi pengguna
filtered_variables = filter_domain_by_constraints(variables, time_constraints, dosen_constraints)

# Ekstrak domain dari jadwal yang difilter
domains = {matkul: [jadwal[1] for jadwal in jadwals] for matkul, jadwals in filtered_variables.items()}

# Debugging: Periksa jadwal setelah difilter
print("Filtered Variables:", filtered_variables)

# Jika tidak ada solusi setelah filter
if not filtered_variables:
    print("Maaf, tidak ada solusi untuk jadwal Anda.")
else:
    # Lakukan backtracking atau pencarian solusi lainnya di sini
    # Misalnya, bisa menggunakan algoritma CSP untuk mencari solusi
    print("Solusi ditemukan!")
    solutions = []  # Pencarian solusi menggunakan algoritma CSP
    solutions_set = set()
    max_solutions = 10  # Batas solusi yang ditampilkan
    csp_backtracking_with_forward_checking({}, variables, domains, solutions, solutions_set)
    
    if solutions:
        for i, solution in enumerate(solutions, 1):
            print(f"\nSolusi {i}:")
            for matkul, jadwal in solution.items():
                kelas, _, dosen = next((k, j, d) for k, j, d in variables[matkul] if j == jadwal)
                print(f"Matkul : {matkul}")
                print(f"Kelas : {kelas}")
                print(f"Hari : {jadwal.split(' ')[0]}")
                print(f"Jam : {jadwal.split(' ')[1]}")
                print(f"Dosen : {dosen}\n")
            if i == max_solutions:  # Batasi output ke jumlah solusi maksimal
                break
    else:
        print("Maaf, tidak ada solusi untuk jadwal Anda.")
