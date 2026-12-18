Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.205
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797574434;
	b=wWQtuPKTFkMwfc32ZZMmb3xl/j5MeCJy1fCNNYq/ITiIz0sH7dQwWhrVG4Vhje+QNY0j
	 90jROIzS5/Gu+v9nwZXoXSIwXY183+S5wcPRMzCJDIE3PgyYvDxFbuEmG4U0AT9Bq/alB
	 lPG7qX/m7c8maR+7HZs+K/VufhNqKLcRYkHrwJXO296e9C7sUvt4wQVNXV7OFqoNM/sQ9
	 0+biKMQO6d6jr+sCgz1GLIBu66Mo6chkNDs2yOfSofQZngx03PQxT0Sqp6+uSdecDk+zD
	 G3YNywiKDmg/d1cBqqmY358v2IrGUoV8f5m8S5/L9MLnmsJx6m22eWvLhkbiW1JVuWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797574434;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=W79mEIGXZti5k9eUuSR9Rt8JGlwucldh8phYpMWlrzo=;
	b=yl45eikRiTGmwAVDACVZyvXz6LgwvBo9YMDyprs4ab+TznNHbxAJ8KFXB4qu5JAloT2r
	 Bk7X9Sv3Nb449SG9CIOf6eNy0XR0h/GCj9u58pynNF4p0DPH+mbcn01AkXfTqaW0+nk4E
	 D8Ak7T3e/lUfbQ882KHv/cAGOU/jSPfrVofNWspA8JPpfa6Pd04lGB+MhbShy8Cs6HurJ
	 uP44G3zZmpukmevKtpQmYKTN/6G/wFFdJfwIVcfKV9a0mSlxykXviB7mHGaGm4j8VeGLa
	 +wn2f6aJnVxLMD3D45beebuXPxwguEeLCztDPPQgnbsUfTE4qUIEPMvKwIUJ30nTCUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=Pu6Pddod;
	arc=none smtp.remote-ip=203.205.221.205
Received: from out203-205-221-205.mail.qq.com (out203-205-221-205.mail.qq.com [203.205.221.205])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16C17606A31D
	for <dm-devel@lists.linux.dev>; Fri, 18 Dec 2026 06:13:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16C17606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=Pu6Pddod
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797574430; bh=W79mEIGXZti5k9eUuSR9Rt8JGlwucldh8phYpMWlrzo=;
	h=From:To:Cc:Subject:Date;
	b=Pu6PddodjjeEQow6+5Uo4QeNEm2SaeEBQF/GhiMwkrZMiLmeBZjZZJ12lRT+xRGe1
	 WgY7yWZ5oE15CPTTJxx6aK5pRvHQYVHUdRZzsf5tHEryNTKMz3396lauJhZ2/PYaGo
	 nzpMtC2bCUamAz69j9ZzYWL5TEMDsFmrGUShAeZ0=
Received: from shuai-VMware-Virtual-Platform.. ([39.165.245.102])
	by newxmesmtplogicsvrszb51-1.qq.com (NewEsmtp) with SMTP
	id 3701C85B; Fri, 18 Dec 2026 14:13:48 +0800
X-QQ-mid: xmsmtpt1797574428tn5y8d63i
Message-ID: <tencent_32E392898D4D60B8774997B0C8C90F369D0A@qq.com>
X-QQ-XMAILINFO: N2zgDHximsrqzXesPuvcJek4V/retEwWt/LmyN9L0uI1Eo51CTSFhjyud4nWYl
	 AqBLXRAov54UDXCw1lzZof1bAdVCAP6cwTVoi2ik1TAS41tLUc8QmaT9xVPQYuZ8rsGZPhiFcBBC
	 UG8CvPHF5KyY+SahMmWHN1g2mNXdc8Bdo4TJOcrWq8iVH/eOcakd6ohtyfETT/M4att1gJWfBX2l
	 iNAinw0+ELAtB63nSszHa5uI0neVYdzLiAb1kqirrlYkiolgFilhhmXQW99RCUQUEcmR45E2AxJk
	 mfmoMkfLPxT091fkOvM1UR2TkIEUrY2lQsit7KBKLIoTJO5WNx+YggfJ/RdBPWwql4OsRcnL2xDf
	 kXZVGmbze3YQPAEYvKTbzXotHrA3ryeN4MMcnk33xdJmxmn4MGDQ5dG7b0bwcJDxxZWYyhNPxox6
	 ImT2LrLoPj5cM14wZQtXNIseuhRCaKq4UPVdeW1oE40GAy83/VoxIDAVWwGO/HWOfpfOjh/g/o4G
	 WeeBjyugZfKAlJiqfiJs1uSAOOm0Yua8ytLH45oHHX+iDn19lqZGM7p7uKpGL0kgRHpopTooc2Gm
	 zFwl89Jj7TnmnoByMIN1MLoaKIRaEZ0qOXDPmTa9YORL85WUuKZ6cVj/3ypOizVUnyfMfs8cGMyC
	 3suzdCj02kvOoBxu5D/53AwkiIQU7IobtcPY/doCrxTtdW/3g80lhG+0fbaFtFI6++pKRCZOauRb
	 DyVRq3Duh2uCftYCqPqrPZbNRNfgfzpeWBYtKqbRZ/hcmZ2jGHb9UszxCmuu1Q+N8acKHl9o00xE
	 pGLmmdd7xKnqnOnuyidjpBa3zhJZ5pX2BIbysj1UusY3bJXshKqBhcxKOGhs0LWYDUVM4p3RVxrV
	 BT8FatvkbJxOd4qqJD7kBDia7+y3HYrS4ECB5qRALNlT4LVuk7P5hHLEo3IFfh6mVwP4227xrKtk
	 LVoVdiapT/nCVQ50dT+LtgMnXJA1t4wRPesESdj+6QJHxGJ6/zGexlWwQ/xTfeeBKdBo1D2HZma4
	 h6jc6mz1BZyFudWo828fi72A8EFoMjuNVHsU4CXPEnNvolnPkaAlk5pd6uvtDgBQ8k0AD13c3cGO
	 Lja7wn
X-QQ-XMRINFO: OWPUhxQsoeAVwkVaQIEGSKwwgKCxK/fD5g==
From: Shuai Liu <847807867@qq.com>
To: dm-devel@lists.linux.dev
Cc: agk@redhat.com,
	snitzer@kernel.org,
	mpatocka@redhat.com,
	bmarzins@redhat.com,
	syzbot+a3ccc404fc43622ae50d@syzkaller.appspotmail.com,
	Shuai Liu <847807867@qq.com>
Subject: [PATCH] dm-snapshot: fix double vfree on alloc_area() failure
Date: Fri, 18 Dec 2026 14:13:47 +0800
X-OQ-MSGID: <20261218061347.60826-1-847807867@qq.com>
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

alloc_area() stores each newly vmalloc'ed buffer directly into
ps->area / ps->zero_area / ps->header_area before attempting the next
allocation. If the second or third allocation fails, the error path
vfrees the earlier buffers but leaves the struct pstore fields pointing
at freed memory instead of clearing them.

When a snapshot is created with a large chunk size recorded in the
on-disk metadata, read_header() frees the initially allocated areas,
re-runs alloc_area() with the large size and the second allocation
fails. The table load then fails in snapshot_ctr() and
dm_exception_store_destroy() -> persistent_dtr() -> free_area() vfrees
the dangling pointers a second time:

  Trying to vfree() nonexistent vm area (ffffc90002442000)
  WARNING: CPU: 1 PID: 6117 at mm/vmalloc.c:3547 vfree+0x15d/0x850
    snapshot_ctr+0xa38/0x2010
    dm_table_add_target+0x58b/0xee0
    table_load+0x3b9/0x7b0
    ctl_ioctl+0x4d2/0xcc0

Fix it by reusing free_area() on the error path, which vfrees the
buffers and clears the struct pstore fields, making the later
persistent_dtr() teardown safe. free_area() is moved above alloc_area()
so it can be called from there.

Link: https://lore.kernel.org/all/80328a0d-0729-4d41-820d-d696549783fb@mail.kernel.org/T/#u

Verified locally with the syzbot C reproducer under QEMU (x86_64_defconfig
with DM_SNAPSHOT and fault injection, no KASAN): the unpatched kernel
reports two "Trying to vfree() nonexistent vm area" warnings per run from
persistent_dtr() during the reproducer's fail-nth sweep, while the patched
kernel runs the full sweep cleanly. Two runs of each state.
Fixes: 7c9e6c17325f ("dm exception store: refactor zero_area")
Reported-by: syzbot+a3ccc404fc43622ae50d@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=a3ccc404fc43622ae50d
Signed-off-by: Shuai Liu <847807867@qq.com>
---
 drivers/md/dm-snap-persistent.c | 35 ++++++++++++++-------------------
 1 file changed, 15 insertions(+), 20 deletions(-)

diff --git a/drivers/md/dm-snap-persistent.c b/drivers/md/dm-snap-persistent.c
index b587ee733056..74fc5c67674b 100644
--- a/drivers/md/dm-snap-persistent.c
+++ b/drivers/md/dm-snap-persistent.c
@@ -167,6 +167,16 @@ struct pstore {
 	struct workqueue_struct *metadata_wq;
 };
 
+static void free_area(struct pstore *ps)
+{
+	vfree(ps->area);
+	ps->area = NULL;
+	vfree(ps->zero_area);
+	ps->zero_area = NULL;
+	vfree(ps->header_area);
+	ps->header_area = NULL;
+}
+
 static int alloc_area(struct pstore *ps)
 {
 	int r = -ENOMEM;
@@ -180,38 +190,23 @@ static int alloc_area(struct pstore *ps)
 	 */
 	ps->area = vmalloc(len);
 	if (!ps->area)
-		goto err_area;
+		goto err;
 
 	ps->zero_area = vzalloc(len);
 	if (!ps->zero_area)
-		goto err_zero_area;
+		goto err;
 
 	ps->header_area = vmalloc(len);
 	if (!ps->header_area)
-		goto err_header_area;
+		goto err;
 
 	return 0;
 
-err_header_area:
-	vfree(ps->zero_area);
-
-err_zero_area:
-	vfree(ps->area);
-
-err_area:
+err:
+	free_area(ps);
 	return r;
 }
 
-static void free_area(struct pstore *ps)
-{
-	vfree(ps->area);
-	ps->area = NULL;
-	vfree(ps->zero_area);
-	ps->zero_area = NULL;
-	vfree(ps->header_area);
-	ps->header_area = NULL;
-}
-
 struct mdata_req {
 	struct dm_io_region *where;
 	struct dm_io_request *io_req;
-- 
2.43.0

