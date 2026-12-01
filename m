Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796109951;
	b=BByqynpQW6yx2kFn8mq6UTTUPPSBEG42t1w1PUj0KyDjflHMzZxF/BRCSrLcAahY52m3
	 SlSw4FtkKUsPbJLm6J53Ia/lnzW2982fqvN73urYVX6pLB5l8Ur7l81kReTb2mt7n68zp
	 kk3rKf+GIMQDnETpBAiEQyXhb/eFWFFmhp3j/XPsOi8Qc/bmT0hTGvstDWWfZvJ49poxY
	 3F0xFS9davMBR1giRuZev45VC1tNd1DVS3ERAiNJQ50J3Sxgr/t/sc73QAOmktrzzfsEV
	 vwKihaWMgpecGQXQvxS2YZ2HSQ1I+o8oShgBkpVjv2z1DKrUWT5Kij6Fv9r7eUyXqTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796109951;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=d4eYHofutZhlgZG6YwZmo4UQKF6PgzIGT0Us1p0TH84=;
	b=MKzbKUgCIsQFIOj442LkKpQFxj8rKtBTwC7Zz5UY1VmMfJTCl7W41/J7KFKKfBGUPHSL
	 PpZ608Ilu4zSr0b4xrbGVB6aysNr3fXNRcbLgQfFCA5+FcXVujw/TO7xiorpRQtXz1e+0
	 WrsPUbbYSj1398ZHDL+R5oj3RXlgp+VLr74xyKZ7h38lxPU1rhTtQp2NkPz0Y3eoMdJnG
	 x2K4enMM9RfZe8eTXB3dXwdJx3gYMLMAoMrpmbUINyyC8BeQmI9o+ljyFbZmtBH0DMHhG
	 itrm9s5hJMFqPr6+KGG7QZzf8NYQ6aXh4+OjEFsPXEKs+kWvpSX//K9RyVsuZ991EPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NMgH79cL;
	arc=none smtp.remote-ip=209.85.215.175
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81A96606A68D
	for <dm-devel@lists.linux.dev>; Tue,  1 Dec 2026 07:25:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81A96606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NMgH79cL
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-cde827b7b95so4022995a12.0
        for <dm-devel@lists.linux.dev>; Mon, 30 Nov 2026 23:25:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796109947; x=1796714747; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=d4eYHofutZhlgZG6YwZmo4UQKF6PgzIGT0Us1p0TH84=;
        b=NMgH79cLbngJ0gboIthehbAUUQKpUDBioWYj6zAvCNwmotPwUeQTli3ZL5DXOsXjkn
         c8F60ynyp5DaROwV+3mlXlZQuip3Kn6QMwICByQLnUibDou2Ex1y5QaHigdqC+x9X4Ow
         xaBfp+iuUQt4o5L84nRRqs//yx+pO4imUEFhUVt4ubI4Qk4yi/GPcXso56PFGWwjR4DJ
         coKYanE23I0kOfQsIkfEqUZAZ8Xzluv7nyhSR7DC07DBZWHXR+EpC+yf4kV8WWUzV9DI
         kLxegiioGzOy+eFPkqWy47Hyx9jS3uOurvKo75ytil2mOeW2K5g1nKi+3o9sbg9jTqfO
         3gvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796109947; x=1796714747;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d4eYHofutZhlgZG6YwZmo4UQKF6PgzIGT0Us1p0TH84=;
        b=plPWJUHyOJcfmHC97qCxRQ1mEGZiakNCKzQNfhgvwaGwPrbtGN1PUgVEHABo+FUdjh
         Kq8xinyzoDQbKcePISeWuaVQtJB3bzt0aEKEQYhrrfLAN6r4BpVuPNnQWr0s3JzceHN+
         am2ox/sKkyYnPndJgMrsw95dH9ON44tazpPnIs9IH/takBtl+Hzm7iDZNp2PRkB2pxk9
         poSXZmy252pgDFfhUvkE35gjJ6McYuYW4m9F0UEdYsQwHw57aHzLgNd9t5D+4sV0uQVs
         S2uKAQfiLrtEAPE3jNWeYXRGmr1r7fzgIExl8EcQC+UAMmk2izhulYfMDipix4COVcmk
         qaWA==
X-Forwarded-Encrypted: i=1; AL+hErFXZKiUPhfpGrMNUECpsw2lF3lF6NIA302oQG5qlHibWnBofpbgobRHH1UOVfSFsH0sPkiFutA81A==@lists.linux.dev
X-Gm-Message-State: APuU4Z/uG5+oobAz8xoq6bWjn5D233QBA4dppLkkIv+36V9eVwGGsyuc
	8akFfjmlluRCOmtW7AgD3cwhatsOEHpdgUsCRg5vPICnvCVtsd4DYVtr
X-Gm-Gg: AZFdTZeVmKB75bJ3/yvRqRrl2PaR/y/w3kP5ppPjfQV/Yv4ta1zH65Bu2E7YZegKP4C
	j4o4KhFiHB7Ru0zmP/H5UGXqJ14H8FMMqXha3aJfcDKCDw/M30rJCFjvjnAPp0RNl6gaTDtqWsO
	TH2J5A40NtXore3yJGTTP9BdjIRoBLgVBxq6ILJKC5bi4BE7qBA+JHAXlgzJkOcm1AO896MSCuj
	N5kxEqs6jVd/1+lbJ0Pse8nnKE00huBwXVVhSKgyjLP4mlM1XBEY3mHq2bzjbG5yAdhsNPpiRAI
	yocP4MwaCgrspXgYHTXjTp1uOg4KOGJAFTxdGGsiFre7R4rz5aLHWBLUxEo92eBNylzgHeoWjaG
	ag4iG/7kQFay0DU5u3FN96+v3LjXdLksiDREzzBC38Ec63dY5dFElxuTUulPtRI8/R/N0aMJIMV
	9EUX3uGfRsvT/sIF4jHM5QIWQ8FmrItQAl3hjONIihQ5Zh4g75AGkEjJTDgYY35fCBWlOHuG/li
	rPpJq89qr+FIr6SWjm8o+d/kylKBm2wazuY5OfaJ1+L95MpzD3GGsGAI6RMZzvHXSEZamR2OeTt
	3X+oom/yAHefg4mP8P9LFaCgyafcFxK1wOKJi/Rd3iMNXZ4VgaDeA3KNoJw+XKEwPYFd+mjiqyn
	WoaxjlW3I5QY411gte6ccy7xjPXkwHPw2CETnNa5le1Q2oMTKYCTAUVn69sUL/mhgEZZKTkrGjx
	h7ZV2SgRW/nBiPyFwBckudkWfCAJSjBUDLLQLxeUllNB352V6fcwiEllQX9vockjIsAKSoX5eML
	U9tFDpYnLTaTbVDQAmWfSggzGF09JvRm8Q=
X-Received: by 2002:a17:90b:2701:b0:3b4:184c:c20e with SMTP id 98e67ed59e1d1-3b41c7b6809mr32583663a91.4.1796109946834;
        Mon, 30 Nov 2026 23:25:46 -0800 (PST)
Received: from yupeng-Desktop-AMD-Ryzen-AI-Max-300-Series.. (c-73-169-192-12.hsd1.wa.comcast.net. [73.169.192.12])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b53479b149sm22660472a91.6.2026.11.30.23.25.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 23:25:46 -0800 (PST)
From: Peng Yu <yupeng0921@gmail.com>
To: Alasdair Kergon <agk@redhat.com>,
	Mike Snitzer <snitzer@kernel.org>,
	Mikulas Patocka <mpatocka@redhat.com>,
	Benjamin Marzinski <bmarzins@redhat.com>
Cc: Joe Thornber <ejt@redhat.com>,
	dm-devel@lists.linux.dev,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Peng Yu <yupeng0921@gmail.com>
Subject: [PATCH v2 0/2] dm thin: complete writes only after the metadata commit
Date: Mon, 30 Nov 2026 23:25:30 -0800
Message-ID: <20261201072532.68398-1-yupeng0921@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

This series adds a new option to the dm thin pool: wait_for_commit. When
wait_for_commit is enabled, a write or a discard will return after the
metadata is committed. By default, wait_for_commit is disabled, and the
option changes nothing for the thin pool.

Patch 1 is a bug fix that does not depend on the option. After a failed
metadata commit, a FLUSH or FUA write could succeed although the thin
device had lost changes. Sashiko's review of v1 pointed to it. Patch 2
relies on it for what happens after a failed commit.

Why we need wait_for_commit:

Assume there is a server A, and the underlying device of its thin pool
is an NVMe-oF device. Server A creates a thin device and exports the
thin device to a remote host via NVMe-oF too. When server A fails, a
control plane will rebuild the pool and thin device on a standby
server B, and server B will export the thin device to the same remote
host. When the remote host issues a FLUSH, server A fails, so the
metadata are not committed to the pool. The thin pool fails over to
server B, and then the NVMe-oF multipath resends the FLUSH to B.
B receives the command and finds nothing to flush. In this case, some
uncommitted data are lost, but the remote host can't get any error.

As the dm thin pool doc says: "the thin-provisioning target behaves like
a physical disk that has a volatile write cache". If the underlying disk
of a thin pool is a remote disk and we want to fail over the thin pool
from server A to server B, the "volatile write cache" is only on
server A, and server B doesn't know about it, so we will get a
consistency issue. The wait_for_commit option could fix this issue with
a performance penalty.

Below is a performance test on my laptop. We got the results in a VM on
loop devices. The numbers are the ones of v1. I did not measure them
again, because v2 does not change the write paths that they exercise.

1 MiB sequential first writes (no zero fill)
|                      | 1 job, depth 1           | 8 jobs, depth 8          |
|                      | MiB/s | mean ms | p99 ms | MiB/s | mean ms | p99 ms |
| no wait_for_commit   | 1307  | 0.65    | 1.59   | 1596  | 39.7    | 276    |
| with wait_for_commit | 131   | 7.57    | 17.7   | 776   | 78.2    | 148    |

4 KiB random writes, mostly to new blocks (allocation and zero fill)
|                      | 1 job, depth 1, 2000 writes | 8 jobs, depth 2, 10000 writes |
|                      | s       | IOPS   | p99 ms   | s       | IOPS    | p99 ms    |
| no wait_for_commit   | 1.16    | 1723   | 0.97     | 4.96    | 2066    | 15.3      |
| with wait_for_commit | 10.5    | 195    | 11.6     | 15.1    | 673     | 49.5      |

4 KiB random overwrites of mapped blocks, 4 jobs, depth 16
|                      | IOPS   | mean ms | p99 ms |
| no wait_for_commit   | 202095 | 0.31    | 1.12   |
| with wait_for_commit | 203293 | 0.31    | 1.13   |

Changes since v1:
* New patch 1: keep the changed flags of the thin devices until the
  commit has succeeded. It replaces v1's patch 1, whose commit_failed
  flag worked around the same problem for plain writes only.
* Patch 2: a plain write is now tested exactly like a FUA write, a
  discard keeps its cell until the commit, and the worker is woken after
  the waiting discards are completed. The notes of patch 2 have the
  reasons for the findings of Sashiko's review that did not lead to a
  change.
* Rebased on the for-next branch of linux-dm.git.

v1: https://lore.kernel.org/all/20261125043325.138351-1-yupeng0921@gmail.com/
Sashiko's review of v1 patch 1: https://lore.kernel.org/all/sashiko-outbox-232598@kernel.org/
Sashiko's review of v1 patch 2: https://lore.kernel.org/all/sashiko-outbox-232600@kernel.org/

Peng Yu (2):
  dm thin metadata: keep the changed flags until the commit succeeds
  dm thin: add wait_for_commit pool feature

 .../device-mapper/thin-provisioning.rst       |  18 ++-
 drivers/md/dm-thin-metadata.c                 |  32 +++-
 drivers/md/dm-thin-metadata.h                 |   6 +
 drivers/md/dm-thin.c                          | 153 +++++++++++++++---
 4 files changed, 182 insertions(+), 27 deletions(-)


base-commit: 5feb56b402e9827d599b4076da9ad71c374b9ef5
-- 
2.43.0

