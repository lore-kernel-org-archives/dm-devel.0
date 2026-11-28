Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795890308;
	b=m/WRlH6reZKwW5NkZhfwrWHyDywy7R1o8Z/SoYg1EXoytDVmNbzSyNZdi+ERZpCoqBqv
	 W6iRvZhMSkP1LpFoWChRWCTqkcrVxsjl9eRcy7dSbvfX4+y/5RANJmd7DX9oHrtuaYBVc
	 n3bD9vyKgztzv9PyFV3xZRu/4xRUEJEDcFNFQLsARkw6Zw5mNcQTPBodr/oWQ4lqfHVNt
	 eB0A17ac0v7vP8flIPHhZj2mk/KNlcnliK5rR2mji7S+3ufmYK3WAYHy0Qmw3A9zN1KS4
	 LD2ZeOiQcfr/fje9awgDmW3+PcRUIJEpWkhWUhgbvmEJPlu0su11fyC1eXQXWD9DIYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795890308;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=JjZvUf82y9vf8OCsTFYPdKKFu/SHURcTDli0h9dQsHI=;
	b=q2Ohg8JbzacRCXZ+o71iVlMKVYxz5x/tumb8xPK5ZflRxBbIkrBVMsHSqDStT0gc276C
	 vRmTNopMLjXGqlXqzJ8SDCEyWaEd2y+YS2xEAYiFnOIUK9NeFRsq4awDmmX8iGCvW4AwQ
	 um5TJ7GDTQoY+V3G7uzPZ/RU2ZnvSPcbi9hO4TE8KtZ4CcDgwnpYIVajWnSNYQmLFVPFk
	 /vZn89CAbGsxl6JxIKMR4uLad+g+tVcZM8htgwTM7DbrrNdxeHnik4LAkyXhfmuMfH8ej
	 iUXWulJGsZ4KuR+iVz0oFlAxqaWYWJgIunA92MgWLkxYNk/0eVanUqR9UuiCqG0Y1xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wm6DR1qM;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2C67606A321
	for <dm-devel@lists.linux.dev>; Sat, 28 Nov 2026 18:25:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2C67606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wm6DR1qM
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c4d21051042so535731066b.0
        for <dm-devel@lists.linux.dev>; Sat, 28 Nov 2026 10:25:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795890306; x=1796495106; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JjZvUf82y9vf8OCsTFYPdKKFu/SHURcTDli0h9dQsHI=;
        b=Wm6DR1qMaLeQZCG58bsz2wT+AzXcVCqWnHUoXUYWTLz/URawIZjjtzsy7XkTr79pmv
         IbG0pdMSXGOjXgQDAmWjWUiIfEXdsHjRyQekE8jf++tQclSaSAFsZ5LR4Z7CZOxNJgH9
         Do7bU5uhRp4BLZ2Qab8qt2sYRLB2YSc/Ftj5+a4ykGgg2O1TGBltl4QwQ62fABFnupZy
         E6TX6J/UDY976eukDpD4YSpZ3bGXEvJJm1vyy27rumB2pvwIphyk1AHHZzwMW+4nNhLT
         URsxo1HztED0KUTGYXK6AzFXLC5fA5NGlpzIP00ypZRsaZfooTy3R5sWQecpmVJVKOU5
         AH9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795890306; x=1796495106;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JjZvUf82y9vf8OCsTFYPdKKFu/SHURcTDli0h9dQsHI=;
        b=llcqnA4jz3NV/5jk6nreCI8himE/k6qEofB66MmY7bVfYlkIiac+YbqW6nBDvSnydi
         vCfCKH6CXqbgDoYMOe2NzWCnyz1clKd6Dv5O/MWlYAEg7GsDFJD5vrJufWVwieA6Gulf
         J3MQ1rMEXfBmnZ5uNEdVVIguIaSFJ+/VNe57FRxwBsp6SgFpLirovVciZzTcAaWsiDvP
         WZCrJIBPX52PTt5ZzfmAFxzoLQp9PntLk4h/AfCUO8Sh6RoopTx/iesZ6K5X2M6lHwK2
         n0Nj8ucTQX6ZTpWOyRIOqgvGUdAOMXxERWPsoybutHuUtiwDK4aNHY2FJvgvXD7KnzoJ
         qqig==
X-Gm-Message-State: APuU4Z+rVs36qMhkBYTx9oQGRX4s3w10cyG1H3VVrqUbOw3SdjruehwL
	a5JuyqJJvESF2hrICZmujf2mlZTLMFYYkhKIWKWU5p4IryUpHsRlTlY2YQC8mnlx
X-Gm-Gg: AZFdTZe0tvceNNA2MRvvMMgH4GgYD2fBoTDJ5Q+46rA6amF7zkedx/c7D5EiLkU7igo
	PD+1lQFawpJsUTVkW7GevDRInBalCWpfwviTTbPs++S8jNIRnZIMhm0woT2JrXJh56aAtI52Sn4
	B/U6wEp5LhaZmARsC9Z3emGK9hMQQC63YcueQT7dzGSvks/ypCW90TLTyKGMMx4/u2d6WvEF3D1
	LJbIrJakgZ2qxXl9jzaxVP61J/FcXjCrX0UVMLPBHGnBFMQstMapF6HJsC5TT++TxS8gFv2Cuv+
	JgKOwTBGYOidzDlxxSNswhRz1qHaNHl4RbSJToXQ1/NkvqFwRztLCPGg2gONOJl4jik3iVe4ku/
	X8nU8hJBef7whhXCb4EYC/t/Zv1aFpVH39+YS91siPb/Xa30yvQGsH7S4+gD0Uf6AjKJ5aPm423
	aG8qzWPW54+JtGzredTOh8BnHu4JQzYcxC0MJKfC88O5MIsKXXpUb90dWpbjfrXkumpTkCqn6Zl
	hYK5PDEN97cTJKF9tIT9PxSqHTVkSr3ibkMIK9o2LYBacD302MsVQb7VtYFcvUqVQ1wW6sUQPyS
	FlOTFIXa4gS8Z8d8t2Y361IW5hT67eu6F2GHu3ilm5FM4ZetWb3ogJDxdaDcdfQaOxn6nzMrMOL
	6/Q==
X-Received: by 2002:a17:906:397:b0:c41:26b8:c49d with SMTP id a640c23a62f3a-c513aab9965mr1801011266b.38.1795890305789;
        Sat, 28 Nov 2026 10:25:05 -0800 (PST)
Received: from localhost.localdomain (87-205-122-125.dynamic.inetia.pl. [87.205.122.125])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afe01a0sm999074466b.68.2026.11.28.10.25.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 10:25:05 -0800 (PST)
From: Kyrylo Biryuk <illofspeed@gmail.com>
To: dm-devel@lists.linux.dev
Cc: mpatocka@redhat.com,
	snitzer@kernel.org,
	agk@redhat.com,
	bmarzins@redhat.com,
	dlemoal@kernel.org,
	hare@kernel.org,
	hare@suse.de,
	linux-kernel@vger.kernel.org
Subject: [PATCH v8] dm zoned: keep polling for idle reclaim after a reclaim pass
Date: Sat, 28 Nov 2026 19:25:03 +0100
Message-ID: <20261128182503.1466284-1-illofspeed@gmail.com>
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

dmz_reclaim_work() re-arms its DMZ_IDLE_PERIOD poll only when
dmz_should_reclaim() returns false at the start of a pass, or when a
pass fails with -ENOSPC or -EBUSY. After a pass it calls
dmz_schedule_reclaim(), which queues the work only if reclaim is needed
right now. When a pass ends while the target is still busy and has
enough free zones, nothing is queued at all. Once the target goes idle,
nothing re-evaluates dmz_should_reclaim() until another zone allocation,
a "reclaim" message or a resume schedules the work, so the random or
cache zones that filled up under load remain occupied.

Seen on md RAID5 members on 27 TB host-managed drives: after heavy
writes the random zones remained occupied for hours on idle targets;
the workaround was a timer sending "dmsetup message <dev> 0 reclaim".

When reclaim is not needed right now, make dmz_schedule_reclaim() queue
the idle poll, so the work stays queued after every pass. It uses
queue_delayed_work(), which leaves already pending work alone, so the
other callers (zone allocation and the "reclaim" message) neither
postpone a pending poll nor delay a pending immediate reclaim.

This change requires commit 9bb1d14877f4 ("dm zoned: back off when
reclaim cannot make progress"): without it, keeping the poll armed
would restart the idle -EBUSY loop described there in every idle
period.

Tested on 7.4-rc3, on a scsi_debug host-managed drive: after a reclaim
pass that ended while the target was busy with 33% of its random zones
free, the unpatched kernel ran no reclaim pass in the following 600
seconds; with this patch, idle reclaim resumed and all random zones
were free about 10 seconds after writes stopped.
With three such drives as md RAID5 members, the first two write/idle
cycles reached all random zones free 23 and 13 seconds after the start
of each write, without a "reclaim" message; without this patch the
first cycle did not drain. The planned ten-cycle run stopped after
cycle 2 because trim did not restore sequential capacity.

Reviewed-by: Damien Le Moal <dlemoal@kernel.org>
Signed-off-by: Kyrylo Biryuk <illofspeed@gmail.com>
---
For 7.5. This was patch 3 of v4/v5 of "dm zoned: fix idle reclaim busy
loops"; it was split out after Mikulas asked to separate bugfixes from
enhancements. The two fixes went in as v7 and are in 7.4-rc3: commit
9bb1d14877f4 ("dm zoned: back off when reclaim cannot make progress"),
which this patch requires, and commit dab527d83462 ("dm zoned: do not
reclaim a random zone into another random zone").

v8: split out of the series, rebased on v7.4-rc3 and retested there
(the test paragraphs above have the new numbers); no code change.

Damien's Reviewed-by is from v4 3/3 (2026-10-13); the code of this
patch is unchanged since then. The back-off fix underneath it changed since
v4: it now also backs off when there is no zone to reclaim (-EBUSY), so
with both applied an idle target with nothing to reclaim runs one
no-op pass per DMZ_IDLE_PERIOD. The Fixes tag of the earlier versions is
dropped: this is an enhancement for 7.5, not a stable fix.

Hannes, on 2026-10-21 you replied to v3 3/3 and suggested simply
rescheduling with no delay at the end of dmz_reclaim_work(), because
its start evaluates dmz_should_reclaim() and re-arms the poll anyway.
That code was already gone by then: v4 (2026-10-13) had moved the idle
poll into dmz_schedule_reclaim(), as Damien asked on the same patch,
and he reviewed that form. It avoids one extra run of
the work after a pass that leaves reclaim not needed; if you prefer the
unconditional reschedule, please say so and I will change it.

Also tested on three 27 TB host-managed SATA drives (single-device
dm-zoned targets, 998 random zones of 256 MiB each, as md RAID5
members under dm-crypt and XFS), with this patch built out of tree for
7.2.10 on top of the two fixes and compared with the fixes alone; one
run each, kprobes attached throughout, the drives behind a SATA port
multiplier on a Marvell 88SE9235, with two other drives on the same
controller being zero-filled at about 218 MB/s:
- after a reclaim pass that ended while the target was busy with 31%
  of the random zones free, then 600 s without test I/O: with the
  fixes alone no pass ran and the zones stayed in use; with this patch
  all random zones were free again within about 260 s;
- ten cycles of new data written into 32 fresh chunks followed by idle
  (on the emulated drives this test stopped after two cycles because
  trim did not restore sequential capacity): every cycle drained
  without intervention, in 2-4 minutes each; with the fixes alone (and
  with the stock module) random zones were still in use after the
  first cycle's 600 s;
- idle for 300 s with all random zones free: 29-30 passes per worker;
- 300 s of single-threaded random 4 KiB O_DIRECT overwrites with
  dm-zoned's free random zone percentage at or below 30 (at most 309
  of 998 free) in 66-73% of the samples, but at most 299 free in only
  2-10% of them (fixes alone: 22-31%): 2,925 writes, 99th percentile
  0.38 s (fixes alone: 2,395 writes, 0.48 s);
- a target suspend with the array running, removal of one member's
  dm-zoned target after the array was stopped, and a "reclaim"
  message, each during a full-zone copy (one occurrence each): suspend
  and removal waited for the copy to end (10-17 s), the copy under the
  message completed without error, no hang or kernel warning;
- sha256 of all written data, read back at the end of the run: no
  mismatch; md parity checks of every stripe of the suspend/removal
  test and of a random sample (about 4%) of the other written stripes:
  no mismatch.

Not tested (this list covers the two fixes and this patch together):
the back-off under write load (every reclaim pass of the overwrite
test copied a zone); single-device -ENOSPC back-off
without cache zones; recovery after freeing a sequential zone;
the effect of the cache-to-random fallback (6 copies ran while the
two-device target was filled, but its own test could not establish its
starting state).

Reboot and power-off, on 7.4-rc3 with this patch loaded (three
scsi_debug host-managed drives as dm-zoned targets under md RAID5 and
XFS): one reboot after the targets had been idle with all random zones
free for at least 25 s, one reboot and one power-off right after a
write that left 1-2 of 6 random zones free on each target. All three
completed (1.6 s, 1.8 s and 4.9 s from the command to "Restarting
system" or "Power down"): the array was stopped, systemd-shutdown
detached all DM devices, and the console showed no warning or hang.
Whether a zone copy was in flight at that moment was not established.

The Assisted-by tag is gone, following commit 1e035297ffda ("docs:
remove Assisted-by references").
I used LLM coding assistants for root-cause analysis, drafts of the code
and changelog, the test harnesses and reviews. I reviewed the code and
changed it where needed, and I am responsible for this patch.

 drivers/md/dm-zoned-reclaim.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/md/dm-zoned-reclaim.c b/drivers/md/dm-zoned-reclaim.c
index 152cb878811..3a4e3a6e4ff 100644
--- a/drivers/md/dm-zoned-reclaim.c
+++ b/drivers/md/dm-zoned-reclaim.c
@@ -643,7 +643,8 @@ void dmz_reclaim_bio_acc(struct dmz_reclaim *zrc)
 }
 
 /*
- * Start reclaim if necessary.
+ * Start reclaim if necessary. Otherwise make sure that an idle poll stays
+ * queued, without delaying work that is already pending.
  */
 void dmz_schedule_reclaim(struct dmz_reclaim *zrc)
 {
@@ -651,4 +652,6 @@ void dmz_schedule_reclaim(struct dmz_reclaim *zrc)
 
 	if (dmz_should_reclaim(zrc, p_unmap))
 		mod_delayed_work(zrc->wq, &zrc->work, 0);
+	else
+		queue_delayed_work(zrc->wq, &zrc->work, DMZ_IDLE_PERIOD);
 }

base-commit: aebb7274476403040d582c61478df8f4a7bf9cd3
-- 
2.43.0

