Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796109958;
	b=HCSoWoKzkp+gfYNeUlYE2KdugBE58flTUJPXhTGy+iB6ZrC3l00wLK0O+CmgYPu6+/Bd
	 SXaBngXSlYh4qm1Y+OIA1AMIwbqwnXCs1kiAiCphS3ClZJMi4H6Lcyz0w94z8coqDfAvh
	 DUmQpcAeg4jp0CT8fdkPEylAiDFs5jRT2v6gM7wVC7ERX3xIGia1V5wCcSahKyqCToDwW
	 6b+fccXmJ7wzlpb0Ne5lwJtqg99Z+Jukl3LoLNNHP7XA1Nf5cfjjXvtop3QeevZLAXz6B
	 /MQiWhfBhA+N6ml28Cg7JYD1jfacPPjc1daKGnqNkFn08xfP1D+5US2rqbxC8StwqCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796109958;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=L+S/DBzWkIPdvNaIrtLtLwAXsjmML9DluGg6hlXUelo=;
	b=cyZ5BO2Otoi5rgTycDns0ifMPyRkVPbsEIkORhufjbGBuDkA9GR9571FvrggH6dnv6f/
	 P7o2fnV9ARaWtMYmPRWImHvMYtWTaXpOwlQ3GvnHEq0rscQ7XMJyMGPww2jKVxnbuwSx9
	 B+5h2fD6cplB8o7unvNz6CicJUiYCPUsU6eJDhJqwkFBW48KvzzUICcKIPWLc8E/OT7ct
	 aDyPTrHLV4cIbVr0f3hglKWaXj4Qz7mvTAL22FqQvDtvdLEsLOenVJkWfqE1CioheKv+O
	 60le91KfttTLNMzY6uvfonQfpVpP36HRYlVs/QI1uc97tCGFtNGqg6g7QVDRj2E/zXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HZ04DewL;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6D68606A33E
	for <dm-devel@lists.linux.dev>; Tue,  1 Dec 2026 07:25:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6D68606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HZ04DewL
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b53db3d0a5so1648259a91.0
        for <dm-devel@lists.linux.dev>; Mon, 30 Nov 2026 23:25:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796109953; x=1796714753; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L+S/DBzWkIPdvNaIrtLtLwAXsjmML9DluGg6hlXUelo=;
        b=HZ04DewLWp01DYSE89f1y2+28MS99j1R+Q3Jih17ZH6FxqSrfyHDkS/7qdtTqVFJlB
         Y/L7aOVdgsupwwLz+9Lf1qLyAwMFRmjPvNc4eB1YdGWTdr5Cq3/u014YVW4bUpikeY/G
         xKL6lr9xPsGYVdIBENrecqpvWL58tRb/hX7zn0/vDNqmyBNP5EGya/2p/KcYJRdT2/sS
         lF62TObMb1HuNn7+Y3Jwf9YB3q+OBBSNnZAjMbqFc8YYN7sBIMrUrTDc1Vx6EiPFAFjk
         ZHhBDjXr4j1rVyOd8woQjBgFQiZSSHew0aaKIl9c7D2j8YnBHnD0pa7zmTMKCuCi6OPa
         DQjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796109953; x=1796714753;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=L+S/DBzWkIPdvNaIrtLtLwAXsjmML9DluGg6hlXUelo=;
        b=Va06iedOY28DZ4rckkzFP10KyX4dfIgudoVaH6Nn6ra34Z0WqK1pZd66q0f+ETA56R
         HgbAadDFcsQy4NIuRMU8TSjS9q5e82c1m+BtkwcR1/oRJLsflKjxe+5KAqIApUOoMFFf
         j9iaWrSKLV+B6rsjK3RbwSPu40rok1x2sYmFa2taLIQVCphGR9gyI40O4NKi983S3Oxz
         SJ2iej4UFzPafbz14tWhFlTtATu5aR2eviOjTu83wNt4TJhLXbzSGHYy7k/WyPI6QiXl
         eBkOGW9BDmtfqwrtNH5VPzk2Twt2wF7kgYTWKk6x8IRSWjL0pc8SOuquNtrSMX2iZNTm
         ObZQ==
X-Forwarded-Encrypted: i=1; AL+hErGDARNV7rBHH8GdGzNSOqGSq1lekhc8YrTbWiNdcO2ZY/Q99OywjHXFHLdVqG/8Wy5DhCzHRqkOag==@lists.linux.dev
X-Gm-Message-State: APuU4Z+sAtg2wVC7wo+7v80MYN5/FApl6G9i7lVsURdXFdi3an3ewvet
	opv03UcWTpm0vHw3NesP82BiLF9mo74Ru1xBfsM4lwfJ+tz/HRbfDF3a
X-Gm-Gg: AZFdTZfpl2IuubxfoFGmRoxZ5eQHDidW6TM/Te7eUdwGx0EubtYXJ7VspyPKZwO9azJ
	Qu6GoiColZ5wzRjl1lxXLF/cE7qpLt9rNpXfDjvkwcFefM+pQfo9fdiJsAEu3cKsHl34J4+3X6x
	FHUg5UqYKdnN2afK+MxMR3YUjuisKHEWx7SYv+zMQ/mEysr39LZ6E6Ba8OmWkBTz0y2KsJFppk7
	LlJ/yguz5QGWkhccfHGsqN1if7DrRbsVNgBgzr+aFArxpmcmpNLjXr6bwCeoy+AEyQPKT/7J9+/
	BVcoSeqTk6uq+prlVjyO1ADaLWfV6Wvg4WHxRrslwDxCqm2nGUPVC5CuQu+UkzzRBimwmSqjpp5
	qEjIny7fG9bln6sMfhvXTaPmST1QKTI/xSMn+rSpG7xeWrNSOKR3N8e3hcZyL03yvymin/oBbJU
	sk99/ddVkvAZcmB2G6PIDOcii4d1zJHMgwE3q4LZUJN9uqzN4rE0m50ydy0fAYusqHHljxJJsTr
	vFI/R8UvbKNfpdWbi5fA7RUGOW7uS/E6FsjLg19nt9mS/48EdgQXSqKldDgbf16DVx3+iR9Kyo6
	gM6CZTlKrMOprPcW72OsXBoiSTzLh+FHNX/mJzIVaDYBgDRqqBYL5tI9IYr/aXIE2UGhg6YYqdq
	ct02zik+WdVDCGW8gYq4YMwS0ekeLxJhidkyfS/CF1oMU3yzEA7S5u57XEJH/raKkElV5PlUn1H
	A1N42rwJz2qGSgmEUJfqWVS4QLPieORBuiS7PKGbiVQqAhYQiTOAsIoH3OkWhBlPBUvIRRYeJi2
	f4UmbgpDPo3x1wP9U4l15KftjKXleR4eA==
X-Received: by 2002:a17:90b:4c4f:b0:3a8:a1f6:3b32 with SMTP id 98e67ed59e1d1-3b41c9541b1mr37407885a91.38.1796109953102;
        Mon, 30 Nov 2026 23:25:53 -0800 (PST)
Received: from yupeng-Desktop-AMD-Ryzen-AI-Max-300-Series.. (c-73-169-192-12.hsd1.wa.comcast.net. [73.169.192.12])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b53479b149sm22660472a91.6.2026.11.30.23.25.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 23:25:52 -0800 (PST)
From: Peng Yu <yupeng0921@gmail.com>
To: Alasdair Kergon <agk@redhat.com>,
	Mike Snitzer <snitzer@kernel.org>,
	Mikulas Patocka <mpatocka@redhat.com>,
	Benjamin Marzinski <bmarzins@redhat.com>
Cc: Joe Thornber <ejt@redhat.com>,
	dm-devel@lists.linux.dev,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Peng Yu <yupeng0921@gmail.com>,
	Sashiko <sashiko-bot@kernel.org>,
	stable@vger.kernel.org
Subject: [PATCH v2 1/2] dm thin metadata: keep the changed flags until the commit succeeds
Date: Mon, 30 Nov 2026 23:25:31 -0800
Message-ID: <20261201072532.68398-2-yupeng0921@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201072532.68398-1-yupeng0921@gmail.com>
References: <20261201072532.68398-1-yupeng0921@gmail.com>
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

The code clears td->changed before a commit succeeds. So we may get the
issue below:
When a commit fails, dm-thin aborts the transaction, and
__set_abort_with_changes_flags() copies td->changed to
td->aborted_with_changes. td->changed is already false, so the abort
records that no thin device lost changes. A later FLUSH or FUA write
then succeeds: bio_triggers_commit() sees no changes, and issue() and
complete_overwrite_bio() do not get to the dm_thin_aborted_changes()
check. The changes of the aborted transaction are lost and nothing
reports an error.

Clear td->changed, and free the closed devices, only after
dm_tm_commit() has succeeded.

Reproducer. The metadata device fails writes but not reads, so the pool
becomes read-only and does not go to the fail mode:

  dmsetup create meta --table "0 16384 linear $META 0"
  dd if=/dev/zero of=/dev/mapper/meta bs=4k count=1 oflag=direct
  dmsetup create pool --table \
    "0 2097152 thin-pool /dev/mapper/meta $DATA 128 0"
  dmsetup message pool 0 "create_thin 0"
  dmsetup create thin --table "0 2097152 thin /dev/mapper/pool 0"
  # map block 0 and commit
  dd if=/dev/zero of=/dev/mapper/thin bs=4k count=1 oflag=direct \
    conv=fsync
  # from now on writes to the metadata device fail
  dmsetup suspend meta
  dmsetup load meta --table "0 16384 flakey $META 0 0 1 1 error_writes"
  dmsetup resume meta
  # provision block 8; the commit one second later fails
  dd if=/dev/urandom of=/dev/mapper/thin bs=4k seek=128 count=1 \
    oflag=direct
  sleep 3
  dmsetup status pool   # ro, needs_check
  # FUA write to block 0
  dd if=/dev/zero of=/dev/mapper/thin bs=4k count=1 oflag=direct,dsync

Without this patch the last dd succeeds although block 8 was lost. With
this patch it fails with an I/O error.

Fixes: da105ed5fd7e ("dm thin metadata: introduce dm_pool_abort_metadata")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/all/sashiko-outbox-232598@kernel.org/
Cc: stable@vger.kernel.org
Signed-off-by: Peng Yu <yupeng0921@gmail.com>
Assisted-by: Claude:claude-fable-5-2 [Claude Code]
---
New in v2. Sashiko's review of v1 patch 1 asked if the clearing of
td->changed could wait until dm_tm_commit() has succeeded. v1 had a
commit_failed flag instead, which covered only the plain writes of the
new feature. This patch fixes the cause for the FLUSH and FUA writes of
every pool, and patch 2 no longer needs the flag.

Tested with the reproducer above. A second thin device of the same pool
that had no uncommitted changes still completes FLUSH and FUA writes
after the failed commit.

Sashiko's review of v1 patch 1: https://lore.kernel.org/all/sashiko-outbox-232598@kernel.org/
v1: https://lore.kernel.org/all/20261125043325.138351-1-yupeng0921@gmail.com/

 drivers/md/dm-thin-metadata.c | 31 ++++++++++++++++++++++++++-----
 1 file changed, 26 insertions(+), 5 deletions(-)

diff --git a/drivers/md/dm-thin-metadata.c b/drivers/md/dm-thin-metadata.c
index 8fca13dcb..ecea21dd1 100644
--- a/drivers/md/dm-thin-metadata.c
+++ b/drivers/md/dm-thin-metadata.c
@@ -852,11 +852,11 @@ static int __begin_transaction(struct dm_pool_metadata *pmd)
 static int __write_changed_details(struct dm_pool_metadata *pmd)
 {
 	int r;
-	struct dm_thin_device *td, *tmp;
+	struct dm_thin_device *td;
 	struct disk_device_details details;
 	uint64_t key;
 
-	list_for_each_entry_safe(td, tmp, &pmd->thin_devices, list) {
+	list_for_each_entry(td, &pmd->thin_devices, list) {
 		if (!td->changed)
 			continue;
 
@@ -872,6 +872,23 @@ static int __write_changed_details(struct dm_pool_metadata *pmd)
 				    &key, &details, &pmd->details_root);
 		if (r)
 			return r;
+	}
+
+	return 0;
+}
+
+/*
+ * The commit has succeeded, so the details of the changed devices are on
+ * disk.  The changed flags must stay set until now: if the commit fails,
+ * dm_pool_abort_metadata() uses them to tell which devices lost changes.
+ */
+static void __clear_changed_details(struct dm_pool_metadata *pmd)
+{
+	struct dm_thin_device *td, *tmp;
+
+	list_for_each_entry_safe(td, tmp, &pmd->thin_devices, list) {
+		if (!td->changed)
+			continue;
 
 		if (td->open_count)
 			td->changed = false;
@@ -880,8 +897,6 @@ static int __write_changed_details(struct dm_pool_metadata *pmd)
 			kfree(td);
 		}
 	}
-
-	return 0;
 }
 
 static int __commit_transaction(struct dm_pool_metadata *pmd)
@@ -937,7 +952,13 @@ static int __commit_transaction(struct dm_pool_metadata *pmd)
 
 	copy_sm_roots(pmd, disk_super);
 
-	return dm_tm_commit(pmd->tm, sblock);
+	r = dm_tm_commit(pmd->tm, sblock);
+	if (r < 0)
+		return r;
+
+	__clear_changed_details(pmd);
+
+	return 0;
 }
 
 static void __set_metadata_reserve(struct dm_pool_metadata *pmd)
-- 
2.43.0

