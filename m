Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798749105;
	b=lA26ng25WQVQiN3Gj2cpN7ESsbS7wdCmbfFgew1WNT5xbrPBBetlvy/GEewbV6kwTgvw
	 3GGlwWbHXNyREGTjfppNKSMsnOqxqceHhLM5hwGk3s7ivBaq5DDSsCU1FHFT5qpTy06Fk
	 RXoQMks8haTt9xDBd9nWuXws3Cg+zacZJ67eGUau3qdmhNqfUG4IPoy3QE3Td0HFkb9yV
	 YJG3DtvrpmXwweweR4Rz6byN4CT1hNJho7LFuheHrJSuSCOV2STpVhjs7K7vplUBPRfkv
	 rPe8coCvmd7gGKqfqlrYFFiYA3KKfjh7DPAwVtnDCBM+hhRxfFYItW44M0Lqn6VY5gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798749105;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=BcoQyjSy1dDXGeSxBAYKL+EVPIMcW5jO/9Z6/rlYCI8=;
	b=lXtKqP5ae0TIg6bFEQKjINjsQ4ZSUjfubI4GbaSivWKqDXqPsa/jRis4L4yMoRoPBvn1
	 VdTvjeSNFQn6x4syUrWyZy1E1l27iU49Dpdd2ILdBrtsxW0pe84iG77k9mmTum+rxKAz9
	 4X/G7UihtDBSVb6ZfTFP7rN8RN5Esrv+FzZSRYLbsoCwSTgYng/jB6noEkXwlhMM4CssA
	 YgK3t8UmgTRjArHpTnfSsLBZkA3/5sJYDR4FwjJTyn6+yoPkfJXIrTEP8iYPqQoHD+EDE
	 ufm06NC7eq5PCr0TBlqJLQU62WvqDiPMPXA6nmSWM0Sf2+mGoZaTQeJMByvxmdF/Yog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PW9dhqUw;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0BA6606A683
	for <dm-devel@lists.linux.dev>; Thu, 31 Dec 2026 20:31:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0BA6606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PW9dhqUw
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f8418cf993so26604165ad.0
        for <dm-devel@lists.linux.dev>; Thu, 31 Dec 2026 12:31:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798749104; x=1799353904; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BcoQyjSy1dDXGeSxBAYKL+EVPIMcW5jO/9Z6/rlYCI8=;
        b=PW9dhqUwcbNCdr0zn+SVcY9b71lWhT+TFaUIhymFisHT2QTLwOIr+13cP/1/qHRGu6
         03Me2zEBEUfu+U8NHDKHlQOf8yBI3tQDSCb5p4B9eHpMz6DQ+5f0hIehbpuOyFcf72DB
         rXX6Nv9Hazy7KvefvYVEl9dOacNnU64jvccS7VlPsOldlzYlpS5xLUnle6cmxFWiTnvV
         Jf/YKdKvCtVv4Brg37PvglLQMmYWiGUM3kRPvWg7cdusLfSP5SgFJ73LYQdOcClMRmBM
         U2Lewbg6m7pdQGWZ+wc6BtmwxbiMYgyYXrk3ak1Wt8gr4oCInwiqee0SWqjuFLP4tGMr
         2aXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798749104; x=1799353904;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BcoQyjSy1dDXGeSxBAYKL+EVPIMcW5jO/9Z6/rlYCI8=;
        b=FHoj/wXeO/oEdWscSu0M7BgVnkcVUqjTXY6HdKIjCC17n/ebauUVTYmGY5/LuzYcf5
         WRpBuZsfh4FKGkOzkGwh7lrbAUuXaLmla352c4pmNEhi9WfRU5ycw5CHULs6y6GM+G/f
         gBmnJ/9AmNMJcORLriuJ1183fcKLleqFrNeRmsEOk7yisWwg1LI7e8pesyBkVpyBn36L
         GphexjtP/sy75wp1mTOJNVuaXBeJghDKh0L1kpywSgrn5gUrFM0Swhi6jwgKprYK3hJJ
         4V4YYE3WXEwzIAzseIUjviTMD9dDvWo0WrUjMPL96G8k93ADJUUr7BDkAIEyQwL6ehdR
         MV9Q==
X-Gm-Message-State: AB4q+uGCW7xfaOEvCdilVdD5OYtUIZfMm8ZsbmHBMsrrtxF/oB7BB/yY
	Wt1EnWEbt6fuNm2j7cRdbEnEmLrek5pzu/e5XD93D3PVOMM53trcwHHz
X-Gm-Gg: AZFdTZfJUIpajWkeku1DgdtJMfxOt8qvBtlTd0Z4cDVRVtMHrO06Ryg9XcUXp1YdPMF
	HzKNhbhTEk9A/6SW0ljmwZbI+1mz06K8En6DvlDbVLCO4gbGJtSNrlLSe3vTSRuvZeNq/xkoUIQ
	eSkiHjeT/w1yBKckDBbo09+Hj/UxQn/t4TGAUPhRl4aVmH/xh2feP6WE/T5h/i1R4iwUOKPtNWX
	BfkRLyrY+VCKHNM/NISC788l346QrMTBOIoahZ0ETV7DKpMsvjtdHw6P32qYUukDF1Pe3Cg69R5
	y7fjJqcL2egIRc04lLAjZdUcZOa3vLdbQi012RedJqCv1nfT0BYZ27SnD5sa+KT1RgsnOfr3hsL
	nk82z8o100Wo/hajQkzd2DMq/jHCNP4zXE5q5Z7BqlFq8Sci2jyiiUPiB4WTl5hV6WI0eNeKqAz
	1NfPxr58psXXtISRbqUd2Sg7CvqCMqUDCd+VLz1h5pzoEcJ+93SRoRvQurhiiNekeJveLlPNbwi
	jZWof10vvGWT9Rb1ioINcACFLnqxz1FMrMB430bzpFc9g5VgGQj2QmRr6PNO4wZWev6ZASgRYNs
	1phpqB8xLWdqT/KF3csKtSnLXtdbO+BPh4q6aNQTvpnhMabq11NK2WUu
X-Received: by 2002:a17:902:ef4e:b0:2f5:9f70:4f1 with SMTP id d9443c01a7336-2f7722f96f7mr234882505ad.18.1798749104226;
        Thu, 31 Dec 2026 12:31:44 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58d8ad179sm257592095ad.67.2026.12.31.12.31.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 12:31:43 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Alasdair Kergon <agk@redhat.com>,
	Mike Snitzer <snitzer@kernel.org>,
	Mikulas Patocka <mpatocka@redhat.com>,
	Benjamin Marzinski <bmarzins@redhat.com>
Cc: dm-devel@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH] dm integrity: drain bitmap work before teardown
Date: Fri,  1 Jan 2027 04:31:39 +0800
Message-ID: <20261231203139.3228789-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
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

In mode B, bitmap_block_work() runs on writer_wq and queues
bitmap_flush_work on commit_wq.  dm_integrity_postsuspend() cancels
bitmap_flush_work and drains commit_wq without draining writer_wq, and
dm_integrity_dtr() destroys commit_wq before writer_wq.  A pending
bitmap_block_work() can therefore queue delayed work on a freed
commit_wq and later run on freed memory.

Drain writer/offload/wait workqueues before cancelling bitmap_flush_work
in postsuspend, and tear down writer_wq first in dtr before cancelling
the delayed work and destroying the remaining workqueues.

Fixes: 468dfca38b1a ("dm integrity: add a bitmap mode")
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
 drivers/md/dm-integrity.c | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/drivers/md/dm-integrity.c b/drivers/md/dm-integrity.c
index b83bdde..f1d5d38 100644
--- a/drivers/md/dm-integrity.c
+++ b/drivers/md/dm-integrity.c
@@ -3827,8 +3827,12 @@ static void dm_integrity_postsuspend(struct dm_target *ti)
 	if (ic->recalc_wq)
 		drain_workqueue(ic->recalc_wq);
 
-	if (ic->mode == 'B')
+	if (ic->mode == 'B') {
+		drain_workqueue(ic->writer_wq);
+		drain_workqueue(ic->offload_wq);
+		drain_workqueue(ic->wait_wq);
 		cancel_delayed_work_sync(&ic->bitmap_flush_work);
+	}
 
 	queue_work(ic->commit_wq, &ic->commit_work);
 	drain_workqueue(ic->commit_wq);
@@ -5553,18 +5557,18 @@ static void dm_integrity_dtr(struct dm_target *ti)
 	BUG_ON(!RB_EMPTY_ROOT(&ic->in_progress));
 	BUG_ON(!list_empty(&ic->wait_list));
 
+	if (ic->writer_wq)
+		destroy_workqueue(ic->writer_wq);
 	if (ic->mode == 'B' && ic->bitmap_flush_work.work.func)
 		cancel_delayed_work_sync(&ic->bitmap_flush_work);
-	if (ic->metadata_wq)
-		destroy_workqueue(ic->metadata_wq);
-	if (ic->wait_wq)
-		destroy_workqueue(ic->wait_wq);
 	if (ic->offload_wq)
 		destroy_workqueue(ic->offload_wq);
+	if (ic->wait_wq)
+		destroy_workqueue(ic->wait_wq);
+	if (ic->metadata_wq)
+		destroy_workqueue(ic->metadata_wq);
 	if (ic->commit_wq)
 		destroy_workqueue(ic->commit_wq);
-	if (ic->writer_wq)
-		destroy_workqueue(ic->writer_wq);
 	if (ic->recalc_wq)
 		destroy_workqueue(ic->recalc_wq);
 	kvfree(ic->bbs);
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
-- 
2.53.0

