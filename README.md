<div id="top">

<div align="center">

# DISTRIBUTED-CHAT-LOGICAL-CLOCKS

*Simulasi Sinkronisasi Waktu & Causal Ordering dalam Sistem Terdistribusi*

<p align="center">
<img src="https://img.shields.io/badge/Python-3.8+-0080ff?style=flat&logo=python&logoColor=white" alt="python">
<img src="https://img.shields.io/badge/Network-UDP_Sockets-0080ff?style=flat" alt="network">
<img src="https://img.shields.io/badge/Status-Completed-success?style=flat" alt="status">
</p>

<em>Implementasi Algoritma Lamport Clock dan Vector Clock untuk Mengatasi Clock Drift</em>

</div>

---

## 📖 Overview

**Distributed-Chat-Logical-Clocks** adalah proyek simulasi yang mendemonstrasikan bagaimana sistem terdistribusi mengelola urutan kejadian (*event ordering*) tanpa adanya jam global yang tersinkronisasi. Proyek ini membuktikan bahwa jam fisik (*wall-clock*) tidak dapat diandalkan karena adanya *clock drift* dan latensi jaringan.

Sistem ini menggunakan **Lamport Logical Clocks** dan **Vector Clocks** untuk menentukan relasi kausalitas antar pesan yang dikirim oleh berbagai node secara independen.

---

## ✨ Features

* 🕒 **Logical Clocks Implementation:** Pelacakan event menggunakan algoritma Lamport dan Vector Clock.
* 📡 **Stateless UDP Communication:** Komunikasi antar node menggunakan socket UDP untuk simulasi yang lebih ringan.
* 🎛️ **Simulated Time Drift:** Mendukung konfigurasi *offset* waktu berbeda di setiap node untuk menguji ketahanan algoritma.
* 📊 **Centralized Logger:** Kolektor data yang melakukan *Topological Sort* untuk memverifikasi relasi *Happens-Before*.
* 🛡️ **Interactive CLI:** Antarmuka interaktif untuk mengirim pesan secara real-time antar peer.

---

## 🏗️ Architecture & Concepts

Proyek ini mensimulasikan interaksi antara 4 Peer Nodes (A, B, C, D) dan satu Logger Node pusat.

### 1. Peer Nodes
Setiap node mengelola status waktunya sendiri:
- **Lamport Clock (L):** Skalar yang menjamin urutan total pesan.
- **Vector Clock (V):** Array/Dictionary yang mampu mendeteksi kejadian konkuren (`||`).
- **Sinkronisasi:** Menggunakan rumus $L_{new} = \max(L_{local}, L_{received}) + 1$ saat menerima pesan.

### 2. Logger (The Collector)
Bertindak sebagai pengamat pasif yang menerima salinan seluruh pesan untuk dianalisis.



---

## 📂 Project Structure

```text
.
├── program/
│   ├── logger.py        # Pusat analisis kausalitas (Collector)
│   └── peer_node.py     # Logika utama sinkronisasi waktu & P2P
├── node_a/
│   └── run.bash         # Konfigurasi & Startup Node A
├── node_b/
│   └── run.bash         # Konfigurasi & Startup Node B
├── node_c/
│   └── run.bash         # Konfigurasi & Startup Node C
└── node_d/
    └── run.bash         # Konfigurasi & Startup Node D