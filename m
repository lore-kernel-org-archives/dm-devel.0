Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798749099;
	b=Okt/IRpr0o0JKw7rn+2/1UjDg10RUmviRHD0c+Vx0G7qOpyAenAwhtwG16zzE0bYuLeD
	 zh/3Q1de0yWmASeO3PjnuuCBETBTc/phM9kRTnRzTKIUV12gV0tPc3y+bHoPdVeDg7cSu
	 VmIKGB0Ulj3oiPd+t+XQmCXMxOzuERCVeWlvwwKacbsuQ0NuNiZfK5WYSqjSihtnp3TDU
	 DoO0wQwyvw2+WTwhnPyE7Hn/6wgWYDZZD9nNHFPMd/ql37eRScZWxUYwrTn5o2gyfCUKs
	 p3UlPuGpdwi7MDI3Wq6jIpLwwlkjzA3DETrSOqzucdmqzPaiemQZXrtLsz8RQKhxlJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798749099;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=0exNgox3wqdVH6D8dP+99tBa9AkkvXbj9E7EmSLctHQ=;
	b=uUhxuOHCc9FI4KtUg8LzJTYBdMNct6/bFgyZUPBM13g5n587c+IoP1r7xsHE/L27jrkD
	 NRVBzEZvtxmaizQv2ov8Fi3IvBbxxaGEG9KtIScwLeXOcYRM8k8mG4MJEfLLqO+9e8GC+
	 bPVFbSsYbPfOC1g8VsdDrXoLWCJHVUJ9M5SoOB9RBeJ7T77PP6mzXEet0Zr3XocmEzY1b
	 u1vjBgsb9fS9EYaoIib9rY0guP8GQQXgWp+vpDzQ/epuIwR4ZQM//EeUNDYLYrFcFFz3w
	 rVohEjP1t012oCaXCDQGfGdUIvUb802B3/Q2cq918uMbDbnpd5FMzynxYMXQhFqpIyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xIq3sfbH;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B601606A683
	for <dm-devel@lists.linux.dev>; Thu, 31 Dec 2026 20:31:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B601606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xIq3sfbH
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso15355525eec.0
        for <dm-devel@lists.linux.dev>; Thu, 31 Dec 2026 12:31:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798749098; x=1799353898; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0exNgox3wqdVH6D8dP+99tBa9AkkvXbj9E7EmSLctHQ=;
        b=xIq3sfbHHJJvN9H8r/ZKRdIWZ3NlPcMZbks4S6rHZYbvLwXlwTLDeiqP6pQjhCNG8J
         x2f85l+sXHPW4lfJy6rrDODOJyl3V2mhNT3qv3Loqsli6v3qgUUu3XUvC6zariTHxSy0
         EUBOO/MPr+Wo6sMIpiQpkwM8Wptpenrn8T1m8BmGo3cD/2o510siCdDINWzk7+WGWr21
         hrk9Qsd+F2DSuMNgUi2mQ8MY76iZ2Saa0BItad3zqnprQ3fTTMcSJ1SLxx0VUn068abx
         hSGJCn881ypYQMAdT0ysfZlVlXehXqftvFcfa9wKJoeBl59YXMFhbbfRk8AEJVaa8ULa
         6bSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798749098; x=1799353898;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0exNgox3wqdVH6D8dP+99tBa9AkkvXbj9E7EmSLctHQ=;
        b=EnvrG55UK6utVDLLnuozgHagVLh1uoDKPce0AzCRxP3dX4XZls8nQoeM7ZS4ZJto34
         7FwpArAVo0N5hTxlSf0o4jPTvsSOd0MX4Vag5FGjv/GZKRhW9SZCZ1WD0g6sxxoMQzAh
         2uw0ByLrNYS2gwfD0jp1lDTuru1AiES+ZiQ4BgI0CqwhD6xiC61JlP9exbXZ8T+oXES6
         bTSlegE/V0NonSXSUCwUQNPrOEEjsbcuTjRJtNz3teNVteugtE1y3TfvCENoUvA/A/ao
         HUgFX53w9qkPnjV8CQwzs9yKN3R5ma0KW5vpXIB8PMoCK59k4N4z2GZjc76tGCNwhgtF
         r8OA==
X-Gm-Message-State: AB4q+uFRU/4sXH9yAusCL1vZ+52iIcXp+PWWTfYOUMF3G0miRfaItGyV
	aUBiDOApWuMxKCUEIBG4cO8tIci9aiGKSS3b73c19PqFUUSKrdeMMsqg
X-Gm-Gg: AZFdTZfX6ul3Gg0WpoDeOOyq2n6Qfkwm0jgd35dR9QmQ/ZR9oAJ+LNrPaTKRe7bpnW8
	eN2TfMLewZkuJ2anI1iZAlR+Ufhy763DKxH3nmLRcpk56YiC+lrHz1NYjS9ndMMG6x0gY+c1s8w
	J6XFMI6K3t8RQkYz5LlUPDpDb7US0VxBbrwVX3xC/0vpbSjSU8jeQSidgEKriFFAdAUj97MO1vH
	G+nhlAgYeJIH8P6ZmrFpor6lvT3e5ixh9uP+ainUszN+iO8PFxSNxKtAxv/ITyrw0uHMiVDZ0Nr
	P2Cs30QPi1gxmg0duQJf1+idz75kW0gLPHOBW421R1Y1ypjx4T5FAB9129ZmhKNcY2kuXBWljcC
	rdkC/8TUq9K084ZdfV4olD1zOOpafJygOEZLf73zPeF1FJFFs5kntzbXn0bd8k1fl4mJOI3aWbo
	+Eeh70HYbIamvXnKTVOMBSGdBuDA3MX+cTHeJ6UaYfGBW5r0PNXztyTIvH5YIcZrQsvCzN5hQ/g
	hJzGhngPUcPYV8uIeR7+3oDpGgHffBhjFCBAamrRb1EoPODTSMegjbcDr5D4iokxo3i7uDv71V7
	2X8zHBP2pNsurkrEnZP9iR4Rc+ChkgI6UxY=
X-Received: by 2002:a05:7300:a947:b0:387:4d80:eebf with SMTP id 5a478bee46e88-38b2785aaaamr50268360eec.5.1798749098392;
        Thu, 31 Dec 2026 12:31:38 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d217346eesm70368624eec.2.2026.12.31.12.31.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 12:31:38 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Alasdair Kergon <agk@redhat.com>,
	Mike Snitzer <snitzer@kernel.org>,
	Mikulas Patocka <mpatocka@redhat.com>,
	Benjamin Marzinski <bmarzins@redhat.com>
Cc: dm-devel@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH] dm log userspace: cancel flush work unconditionally on dtr
Date: Fri,  1 Jan 2027 04:31:33 +0800
Message-ID: <20261231203133.3228639-1-0xbeac@gmail.com>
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

userspace_dtr() only flushes flush_log_work when sched_flush is set.
A racing do_flush() clears sched_flush after userspace_flush() requeued
the delayed work, so dtr skips the flush, destroys dmlog_wq and frees
the log context while flush_log_work is still armed.

Cancel the delayed work unconditionally on dtr, and flush it
unconditionally on postsuspend, independent of sched_flush.

Fixes: 5066a4df1f42 ("dm log userspace: allow mark requests to piggyback on flush requests")
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
 drivers/md/dm-log-userspace-base.c | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/drivers/md/dm-log-userspace-base.c b/drivers/md/dm-log-userspace-base.c
index 48daa41..886ae5d 100644
--- a/drivers/md/dm-log-userspace-base.c
+++ b/drivers/md/dm-log-userspace-base.c
@@ -335,10 +335,7 @@ static void userspace_dtr(struct dm_dirty_log *log)
 	struct log_c *lc = log->context;
 
 	if (lc->integrated_flush) {
-		/* flush workqueue */
-		if (atomic_read(&lc->sched_flush))
-			flush_delayed_work(&lc->flush_log_work);
-
+		cancel_delayed_work_sync(&lc->flush_log_work);
 		destroy_workqueue(lc->dmlog_wq);
 	}
 
@@ -373,7 +370,7 @@ static int userspace_postsuspend(struct dm_dirty_log *log)
 	/*
 	 * Run planned flush earlier.
 	 */
-	if (lc->integrated_flush && atomic_read(&lc->sched_flush))
+	if (lc->integrated_flush)
 		flush_delayed_work(&lc->flush_log_work);
 
 	r = dm_consult_userspace(lc->uuid, lc->luid, DM_ULOG_POSTSUSPEND,
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
-- 
2.53.0

