Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=51.250.60.161
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798561300;
	b=Wl9YCSpaTNmCKISm278KMCDLVvVZ4tIUUbdksup7VB7ugivaLTPhb9BJ2UEgE6VQk0Y3
	 mq+7UyPmqrZa6QGOb7/zh55mPDMsZtIq6Lx/mhaIAAGrisNlg5HK32Tv6up6P4HQsavU7
	 g1OZGobIg7mK2RGm3iyoDqSCkQjHZvR7HS1uNcVfK9ONCGgo91rZpfcatYmo+mtaOCmTx
	 kfdIp/e0jStwdjk4cfP5zOy+zYyGD73Xt1uZw1iJYMC8ZnzGHwTsOG+RUS1m5cNezSM4V
	 8OoRI+kYK3HmZKmFa0XSt+QIo/pr+XyW/kAxYAV1eGv5mJdII3Amm2EBYRfQSCfZ7xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798561300;
	h=DMARC-Filter:Received:Received:X-Yandex-Fwd:DKIM-Signature:From:To:
	 Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+hAAYCnRRuec+PQvF4l2oTnuwV4Bgs9nviTdrgUh97E=;
	b=2PC+M9hqpUENo/hJGNTCIL4PVoGjpkVOOFnV7UgDV7Rc0zQ29Gt+XJZwb65lhQlWcOKg
	 zLoBrnPxPOWCGhCRj8wKpgu4SQnmEE46aQcLgGTA0NpUMGkXoKqrTY1i8qqOBskd8VThq
	 4rlCmtj+hbdEfC7CX9FmxqYXUY1Er+/zZGjE2PyECGPNAdvRs8r28BLCBhjsBcsaOlPSF
	 RgzJr3HHD4YwsPZcPI1YQ6JIVLvPxo9uv4OLYQSAZ6c5I+lI+2vU1HfqtMNdAniQn8aKB
	 m/7U0TexXQfSHzHLUyVm3kIzW+TMjb4odarsE2pQ19PVhNssHKlaC9houl53DpXo/kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yandex.ru;
	spf=pass smtp.mailfrom=yandex.ru;
	dkim=pass header.d=yandex.ru header.i=@yandex.ru header.a=rsa-sha256 header.s=mail header.b=WdzAjWvI;
	arc=none smtp.remote-ip=51.250.60.161
Received: from forward101d.mail.yandex.net (forward101d.mail.yandex.net [51.250.60.161])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D47DD606A501
	for <dm-devel@lists.linux.dev>; Tue, 29 Dec 2026 16:21:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D47DD606A501
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=yandex.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yandex.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=yandex.ru header.i=@yandex.ru header.a=rsa-sha256 header.s=mail header.b=WdzAjWvI
Received: from mail-nwsmtp-smtp-production-main-55 (mail-nwsmtp-smtp-production-main-55.yp-c.yandex.net)
	by forward101d.mail.yandex.net (postfix) with ESMTPS id 2ECB4C006D;
	Tue, 29 Dec 2026 19:21:34 +0300 (MSK)
Received: by mail-nwsmtp-smtp-production-main-55 with ESMTPSA id VLpCP6uYoKo0-VnlpK0W0;
	Tue, 29 Dec 2026 19:21:33 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yandex.ru; s=mail;
	t=1798561293; bh=+hAAYCnRRuec+PQvF4l2oTnuwV4Bgs9nviTdrgUh97E=;
	h=Message-ID:Date:Cc:Subject:To:From;
	b=WdzAjWvIS9cCNNhmefbMH23nfsiTPr50/87XsxoJXptgRHmWFMlQXdGQ/fLy5Npnh
	 r4wq1fvRhPxaBt5GQlEbBFRWRMtWdz+iHk2y2YvTlfJBPqJeQbxaMncx+B52IzmCsL
	 roT78yA3DM4uIqIPXw3KYC55X3U0tEQAXOsbta04=
Authentication-Results: mail-nwsmtp-smtp-production-main-55; dkim=pass header.i=@yandex.ru
From: Dmitry Antipov <dmantipov@yandex.ru>
To: Alasdair Kergon <agk@redhat.com>,
	Mike Snitzer <snitzer@kernel.org>,
	Mikulas Patocka <mpatocka@redhat.com>,
	Benjamin Marzinski <bmarzins@redhat.com>
Cc: Taiqi Ding <yinshibai114@gmail.com>,
	dm-devel@lists.linux.dev,
	Dmitry Antipov <dmantipov@yandex.ru>
Subject: [PATCH] dm-io: do not submit an uninitialized bio in do_region()
Date: Tue, 29 Dec 2026 19:20:55 +0300
Message-ID: <20261229162055.1142703-1-dmantipov@yandex.ru>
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

Fix this issue by adjusting the bio submission loop in do_region()
so it's never ever entered if there is no data to submit, except
the REQ_OP_DISCARD and REQ_OP_WRITE_ZEROES cases.

[1] https://syzkaller.appspot.com/bug?extid=3de65d76e09d6917dd63
[2] https://lore.kernel.org/all/179825348110.35552.18442404284937488341@gmail.com

Signed-off-by: Dmitry Antipov <dmantipov@yandex.ru>
---
 drivers/md/dm-io.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/md/dm-io.c b/drivers/md/dm-io.c
index 777b917be400..ee7223abe4ee 100644
--- a/drivers/md/dm-io.c
+++ b/drivers/md/dm-io.c
@@ -318,7 +318,8 @@ static void do_region(const blk_opf_t opf, unsigned int region,
 	 * where->count may be zero if op holds a flush and we need to
 	 * send a zero-sized flush.
 	 */
-	do {
+	while ((op == REQ_OP_DISCARD ||
+		op == REQ_OP_WRITE_ZEROES) || remaining) {
 		/*
 		 * Allocate a suitably sized-bio.
 		 */
@@ -362,7 +363,7 @@ static void do_region(const blk_opf_t opf, unsigned int region,
 		atomic_inc(&io->count);
 		submit_bio(bio);
 		WARN_ON_ONCE(opf & REQ_ATOMIC && remaining);
-	} while (remaining);
+	}
 }
 
 static void dispatch_io(blk_opf_t opf, unsigned int num_regions,
-- 
2.98.0

