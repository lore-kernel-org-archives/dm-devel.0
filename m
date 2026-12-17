Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797482507;
	b=f9iHRnj02yMZLsBMZEisuLvxh7gurPDK4PspaxNyWJS22F4NBY5u8xEQwhbObjxE3Clz
	 YkTxBqwNl9ae6D4aViuoiwKkfgk0vpgQYPrU5U6oEWPZdCoEYoUP25NMRFCKWY4gCYIHw
	 +OgcQnFFbFmnF+I57BEEAvB1mOE4AQMbXGzjz3fM8Pq1VFrqRq5I2eyO7Fo1uQMKIfNYj
	 YZ/+3Miy1wAQaP1Qz9MkkhjysMXHkVhsNgYsKLhMf269MsQpAjErNjAtnEaI1XuEBiC2M
	 qCysNzr9ifoqXXo9X/Jlrtw206BqegQyTlWrQ9UxxnXG7MUlrPa7XOxvEpBG7UPIbpw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797482507;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=1GWOgq2vavFW5VVnnGa4asAa9zRxFF0TlxgqTXVFJsE=;
	b=tUuktYFSwXpOpx811PC0VXZbAaCGpOpPNQ6BmJG9aJUOB/N3TCDNKq0h/K9qbLZtFdtn
	 euoVB7fuCjA6Q6F2Eo+/OJHT9UW1Z/i37aTzgHueozhPYYK8hc0i1LpMSV76Va6LaxRf9
	 75FEZITs5bjRccr+CuqirbRWgReHSanC5CbAYNpOCIKwxa0Zls4rmmKXY8p9OD4qiJJ+L
	 YF2YoWyZIL7nUxih9slPFeulV7b498INx3JE81o+dzIud74tkIa2zoOY3us0pCqU/8uYq
	 qSdGhDT9gi3RMQrs/YNhufWXbR910DiO+PsREnJAZ7Ftu6DJn0uIHqyFkRDGQUCA0bQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M38kCCNW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9490B606A31D;
	Thu, 17 Dec 2026 04:41:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M38kCCNW
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797482507;
	b=WJQkmXsMHjFz8jqNFXcUA6JeyR5L/KZ8jK8UlLDCmDeyuCKsc7ZLbV4lDBNaaZj/nk75
	 7UadSmkt6D1Yvt4JNviOI5vxDSV0ORVeWkGJkR6znkGpBC4qOl+J998s1RicSX48e+OK3
	 fhcM/pfyuPaLh3CNqMMQApVr5AqxuSkNhly35yBha5wsR+EWfQGEmdp0xJlLj2dubbmWZ
	 Y6L3lQSNSYKpMc2PXqxIlDuwfDFE8F3lAmK1X4X5RrYbTjpyS/U6BUe2TviZz7yRK7Hnr
	 dj2t4742n+q0pGgkuYzeL9ei9ZCVa/RLWRIwJE7+BaLMDywsUHQOix1MacES3rtt2Ug==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797482507;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=1GWOgq2vavFW5VVnnGa4asAa9zRxFF0TlxgqTXVFJsE=;
	b=l4+q4PZkCPyXibKKSjk6cfHP40BkdEW5/oFerVZYv8hFVhp1holnj5rRtrmwB3Y4VjL7
	 he9bM4/lrVsej1KP1kAclQdgpGhNxeQfpQpvTieBrceuZsG9esGJfuV0WnC+huzDCUSpb
	 tUv1FPavIPNb5Gl1w9d4KS/1mdnV9tsR7k/Fds6KQ+74PGD8OZSnzeOZcGI6ra1hEaROp
	 8UKiin5IboDe6RlCAhCSvCa6/5xCHaPa0NmfqV1Z229T8uHTEvqTD4jvPtDJX9a+82/hi
	 8dicv7duWsdo6djUsWcUGAL6jYY1KIrs86MD1QEyM8MaeBzS6zE14clPrG69c7eQF4g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BF6131F01564;
	Thu, 17 Dec 2026 04:41:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797482507;
	bh=1GWOgq2vavFW5VVnnGa4asAa9zRxFF0TlxgqTXVFJsE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:Reply-To;
	b=M38kCCNW8FxfdhrCVKzTbr8Fx8Q5S12+K9qS1jgezT2pxrlfjFxqDpFzrI5FUfOrL
	 wrAFF8wzQwA9CjEtwtYSTVITisSu7Qm/VFSuXTEBVOHWRIHyY8QrNXXDO7LR5q7PfB
	 nYCsKfdazL4l8YR316nNyBZpPdI1tZg4GUXne7VYfUJ1s5n93JE8hbXs75RMwKlSac
	 iTh84FtTA3DOWqk7ifh/4w1/WckyKlGh7S2yuz2m4PYewuXE2i9bRScHPEEjgRPVhZ
	 VcfKRXZrPv6QFXYYrFpiy41ceN8xlGs2b9YrgAvExCKTgu02oCXJ+kzJDkJMtqLbqi
	 oPUUh6LoDgrNg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 490AD54A58;
	Thu, 17 Dec 2026 04:41:46 +0000 (UTC)
From: Bin Luo via B4 Relay <devnull+luob87709.gmail.com@kernel.org>
To: Alasdair Kergon <agk@redhat.com>, Mike Snitzer <snitzer@kernel.org>, 
 Mikulas Patocka <mpatocka@redhat.com>, 
 Benjamin Marzinski <bmarzins@redhat.com>
Cc: dm-devel@lists.linux.dev, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
Subject: [PATCH 1/2] dm-integrity: validate recalc_sector alignment in
 superblock
Date: Thu, 17 Dec 2026 12:41:45 +0800
Message-ID: <20261217044144.492-2-luob87709@gmail.com>
In-Reply-To: <20261217044144.492-1-luob87709@gmail.com>
References: <20261217044144.492-1-luob87709@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797482504; l=2895;
 i=luob87709@gmail.com; h=from:subject:message-id;
 bh=cYjJcAZmyFZyZNhrLjcGuzz6+r/oxyuorX3KW5bPnv0=;
 b=vgU8GirjkAbkDOeddr28ZZpgtdwF6+qbOtfuKvDTit1yeEktAGmgK6GHm7JBArZmewWmEAvA1
 sQ+97pOfVnvDhAqX6tmlSvmFxw+akvB9cAnnz45xBOVpEncqsDEEV3v
X-Developer-Key: i=luob87709@gmail.com; a=ed25519;
 pk=qac/JyfPpjPD91IsbcZY5AvHG2LdM5meIPeVzh4kuN0=
X-Endpoint-Received: by B4 Relay for luob87709@gmail.com/default with
 auth_id=1739
X-Original-From: Bin Luo <luob87709@gmail.com>
Reply-To: luob87709@gmail.com

From: Bin Luo <luob87709@gmail.com>

When SB_FLAG_RECALCULATING is set in the on-disk superblock, dm-integrity
assumes sb->recalc_sector is aligned to ic->sectors_per_block.  With
block_size > 512 (ic->sectors_per_block > 1), neither dm_integrity_ctr()
nor dm_integrity_resume() checks this alignment.

If a crafted or corrupted superblock has SB_FLAG_RECALCULATING set with an
unaligned recalc_sector (either on initial load or after the superblock is
modified while the device is suspended), dm_integrity_resume() triggers
immediate kernel BUG() crashes:

- In journal, direct, or inline mode, integrity_recalc() and
  integrity_recalc_inline() pass the unaligned recalc_sector to
  add_new_range_and_wait() -> add_new_range():

    kernel BUG at drivers/md/dm-integrity.c:1226!
    RIP: 0010:add_new_range+0x2c0/0x490
    Call Trace:
     integrity_recalc+0x36c/0x1650

- In bitmap mode without SB_FLAG_DIRTY_BITMAP, dm_integrity_resume()
  passes the unaligned recalc_sector directly to block_bitmap_op():

    device-mapper: integrity: invalid bitmap access (1,7def,3,12,2)
    kernel BUG at drivers/md/dm-integrity.c:604!
    RIP: 0010:block_bitmap_op+0x501/0x610
    Call Trace:
     dm_integrity_resume+0x1804/0x2040

Reject an unaligned recalc_sector whenever SB_FLAG_RECALCULATING is set in
dm_integrity_ctr(), and validate it again in dm_integrity_resume() after
re-reading the superblock (restoring ic->sb_copy and failing the device on
mismatch).

Fixes: a3fcf7253139 ("dm integrity: recalculate checksums on creation")
Cc: stable@vger.kernel.org
Signed-off-by: Bin Luo <luob87709@gmail.com>
---
 drivers/md/dm-integrity.c | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/drivers/md/dm-integrity.c b/drivers/md/dm-integrity.c
index 6968e38..9924d42 100644
--- a/drivers/md/dm-integrity.c
+++ b/drivers/md/dm-integrity.c
@@ -3941,6 +3941,14 @@ static void dm_integrity_resume(struct dm_target *ti)
 		goto skip_writes;
 	}
 
+	if (unlikely((ic->sb->flags & cpu_to_le32(SB_FLAG_RECALCULATING)) &&
+		     (le64_to_cpu(ic->sb->recalc_sector) & (ic->sectors_per_block - 1)))) {
+		memcpy(ic->sb, ic->sb_copy, sizeof(struct superblock));
+		DMERR("Corrupted superblock, recalc_sector is not aligned to block_size");
+		dm_integrity_io_error(ic, "superblock check", -EINVAL);
+		goto skip_writes;
+	}
+
 	if (ic->mode == 'R')
 		goto skip_writes;
 
@@ -5395,6 +5403,13 @@ try_smaller_buffer:
 		ic->sb->recalc_sector = cpu_to_le64(0);
 	}
 
+	if (ic->sb->flags & cpu_to_le32(SB_FLAG_RECALCULATING) &&
+	    (le64_to_cpu(ic->sb->recalc_sector) & (ic->sectors_per_block - 1))) {
+		ti->error = "Corrupted superblock, recalc_sector is not aligned to block_size";
+		r = -EINVAL;
+		goto bad;
+	}
+
 	if (ic->internal_hash) {
 		ic->recalc_wq = alloc_workqueue("dm-integrity-recalc",
 						WQ_MEM_RECLAIM | WQ_PERCPU, 1);
-- 
2.43.0



