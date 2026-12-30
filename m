Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=51.250.60.161
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798607370;
	b=k4LQUUPQ7XKtoEbPS3Az7d2X+z9TPQCiHfp1Aiinx7QSn3duhu624IhYFzEa6kWas5M/
	 v7c98RVSbSqzbTfst1YDCtCNW+IdxRzYw3cB/nQfd2oBswM+an3VwLz178aYxBU2NHMNt
	 TBRaT6NRoJJD169Szo0vJ6OjotqJIHobtChXXXNzowp0VU54GC3sVwMzih5DJGHeKOczx
	 XyMQGWOWgolQLjX5+qT8TEap+yVqGLF9oSwh/HrLISQRoJpk1H0/Pr4LmCp40k/mOXp5X
	 /9ZAvXAq76QyUSuX7hnHhy7qdPP1C3imgf/cD/q1sPbVIInJWLC6GRTd6ln6jpDOm8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798607370;
	h=DMARC-Filter:Received:Received:X-Yandex-Fwd:DKIM-Signature:From:To:
	 Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hycDyNlVvrbaKtZXbyp5ZJ08Nkof+tgHrx4+sAHIwek=;
	b=dbMhjaC+wwFdLBmaTVsWbrFmgQG6RL8rkRehidYBd2AbpAFOrUMGWGHsv8FsxUeb5jcG
	 nHoMgD4tiBYWZIAukHgGNkfuGZdRwT/6m+qRECRcHETmHfbAsB049SV9NCL2XbhvOFxz2
	 FqeP635q+X/Z17F1ydKO5F+kFxrixRdX9eM+DqE/YLOwxUMoEC2H6r20zvytLShdnUq9X
	 niXpXQcy3TxlxSH+o4p/p0gpk+giWCfYdZBR1BRNTl2PWBa+FkYudw0ufiljUMyVuCliZ
	 l6HiVNxWKrTG8SfJbxM106OxHVSQDhotgGloxukU1pA91SIQfyWvS5NjlYJ1kYbRDxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yandex.ru;
	spf=pass smtp.mailfrom=yandex.ru;
	dkim=pass header.d=yandex.ru header.i=@yandex.ru header.a=rsa-sha256 header.s=mail header.b=ZZbA38vp;
	arc=none smtp.remote-ip=51.250.60.161
Received: from forward101d.mail.yandex.net (forward101d.mail.yandex.net [51.250.60.161])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 846FF606A31F
	for <dm-devel@lists.linux.dev>; Wed, 30 Dec 2026 05:09:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 846FF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=yandex.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yandex.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=yandex.ru header.i=@yandex.ru header.a=rsa-sha256 header.s=mail header.b=ZZbA38vp
Received: from mail-nwsmtp-smtp-production-main-14 (mail-nwsmtp-smtp-production-main-14.yp-c.yandex.net)
	by forward101d.mail.yandex.net (postfix) with ESMTPS id E4718C004D;
	Wed, 30 Dec 2026 08:09:17 +0300 (MSK)
Received: by mail-nwsmtp-smtp-production-main-14 with ESMTPSA id F9fixt3heGk0-UURif8AT;
	Wed, 30 Dec 2026 08:09:17 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yandex.ru; s=mail;
	t=1798607357; bh=hycDyNlVvrbaKtZXbyp5ZJ08Nkof+tgHrx4+sAHIwek=;
	h=Message-ID:Date:Cc:Subject:To:From;
	b=ZZbA38vplbuaJ4UKiLBsIZVkE9TIvfqXj4F4TL0f3oxvvjXykjBaJHIfE4BUjAfs4
	 xQyh9E+g1ZRVLpc4jVVgry4RpRTkPS961GKxwYO2Tdoy/867LZblJAEgW2ZWfO7Wcp
	 wbPoAiZWRoA7Q+rRJ1JhZ0aaKBwj6ZEgbEJe4ock=
Authentication-Results: mail-nwsmtp-smtp-production-main-14; dkim=pass header.i=@yandex.ru
From: Dmitry Antipov <dmantipov@yandex.ru>
To: Alasdair Kergon <agk@redhat.com>,
	Mike Snitzer <snitzer@kernel.org>,
	Mikulas Patocka <mpatocka@redhat.com>,
	Benjamin Marzinski <bmarzins@redhat.com>
Cc: Taiqi Ding <yinshibai114@gmail.com>,
	dm-devel@lists.linux.dev,
	Dmitry Antipov <dmantipov@yandex.ru>
Subject: [PATCH v2] dm-io: do not submit an uninitialized bio in do_region()
Date: Wed, 30 Dec 2026 08:09:14 +0300
Message-ID: <20261230050914.1174824-1-dmantipov@yandex.ru>
X-Mailer: git-send-email 2.98.0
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

Testing around [1] with AI-suggested patch [2], I've noticed the following:

BUG: KMSAN: uninit-value in blk_mq_submit_bio+0x31a2/0x3550
 blk_mq_submit_bio+0x31a2/0x3550
 __submit_bio+0x6e/0x7e0
 submit_bio_noacct_nocheck+0x2f9/0x10d0
 submit_bio_noacct+0xef3/0x1370
 submit_bio+0x492/0x4c0
 async_io+0xed7/0x17c0
 dm_io+0x5b9/0x910
 dm_bufio_write_dirty_buffers+0xf83/0x1250
 dm_bm_flush+0x6d/0xc0
 dm_tm_pre_commit+0xd3/0x160
 __create_persistent_data_structures+0x870/0x1340
 dm_clone_metadata_open+0x2d2/0x1070
 clone_ctr+0xca5/0x1990
 dm_table_add_target+0xa45/0x1510
 table_load+0x49e/0x1390
 dm_ctl_ioctl+0xe64/0x1450
 __se_sys_ioctl+0x1ae/0x370
 __x64_sys_ioctl+0x92/0xf0
 x64_sys_call+0x302f/0x3350
 do_syscall_64+0x12b/0x370
 entry_SYSCALL_64_after_hwframe+0x77/0x7f

This report is triggered by the following scenario:

1) dispatch_io() calls do_region() due to RQ_PREFLUSH with
   where[i].count is 0.
2) do_region() extracts an op, which is REQ_OP_WRITE, and makes
   an attempt to create suitable bio using bio_alloc_bioset().
3) since 'remaining' is 0, bio_max_segs(...) returns 1, and
   resulting bio has 1 I/O vector.
4) again, since 'remaining' is 0, this vector is never filled
   by bio_add_page() and passed uninitialized to submit_bio().

Fix this issue by adding an extra I/O vector only if there is
some data to submit.

[1] https://syzkaller.appspot.com/bug?extid=3de65d76e09d6917dd63
[2] https://lore.kernel.org/all/179825348110.35552.18442404284937488341@gmail.com

Fixes: 06a0b333e584 ("dm io: bump num_bvecs to handle offset memory")
Signed-off-by: Dmitry Antipov <dmantipov@yandex.ru>
---
v2: adjust bio_max_segs(...) to return 0 if there is no data (somewhat
    suggested by Sashiko) and add Fixes: tag
---
 drivers/md/dm-io.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/md/dm-io.c b/drivers/md/dm-io.c
index 777b917be400..d112674214d6 100644
--- a/drivers/md/dm-io.c
+++ b/drivers/md/dm-io.c
@@ -329,7 +329,8 @@ static void do_region(const blk_opf_t opf, unsigned int region,
 			break;
 		default:
 			num_bvecs = bio_max_segs(dm_sector_div_up(remaining,
-						(PAGE_SIZE >> SECTOR_SHIFT)) + 1);
+						(PAGE_SIZE >> SECTOR_SHIFT)) +
+						 (remaining ? 1 : 0));
 		}
 
 		bio = bio_alloc_bioset(where->bdev, num_bvecs, opf, GFP_NOIO,
-- 
2.98.0

