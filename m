Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798220814;
	b=0/b47ikWhKMWJImllkZ9D1G1J115td3xuGIpdgjG4rbrSwp/+pONm35GjUM3ypInJr/k
	 S8XFBS+QPlaSFGfglulToS5tyaURhcklP59LTkJ8RyIx/n1r0kHuJwAOL8+/TiK/TnKTW
	 +CnWHB6B1rdqC0brBkDNE/KlsOgxlVivqa4LADCzt66TULCVaDD/XZwCbGXUoa2ow2M/+
	 +910Nak42BoP9BGrPVHgwVyqKjq6RBBtYQ5GtvPua3LTOGBBglh6Duj8ys4BiZ5ResUFA
	 QrtfTvizv6cryMYKXY+6WxGHhO734HknWaGJMtTAmvrsq4K8aDoadG0K2sPs8WTl9Tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798220814;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:Mail-Followup-To:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=m034SbyDiqSF+NYcLYnFe+ii7s5ylgn3FZ0KewABISE=;
	b=S+Aez41Oa4B5s1wQcthgGFp2fdU6q1pR0PvnC+yUvEKjkid5SKL4DcC0ck5Th4Ls2Rsh
	 C46rjj+9T3MguMJCSzea6xWHGr9bT/EktGUAcCx4tBSZsW0GkQdmDKxDKd1qsipAvOsnu
	 LPZOryzDuPKqcFjxURDyfzUdF61aGaYSzI0BX+NYgPCL+XwE188mtI+xsi581nsiYlWHb
	 JQ6hM/eF3HvzNe+vYkNqiFHL/82QK80d5ganGo4RhdNq6TacqIU2q5+f1Zc4FrpFQ/LpQ
	 G/ZwP4pHCB/9e8uh/s3EgywoCpa+T+pXFTLd4KjW6gQdnfUXjQUufT7Rmmh4PQYdOwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=kfWD0wwZ;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1723606A322
	for <dm-devel@lists.linux.dev>; Fri, 25 Dec 2026 17:46:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1723606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=kfWD0wwZ
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4f15e363f36so225023f8f.2
        for <dm-devel@lists.linux.dev>; Fri, 25 Dec 2026 09:46:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1798220812; x=1798825612; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=m034SbyDiqSF+NYcLYnFe+ii7s5ylgn3FZ0KewABISE=;
        b=kfWD0wwZtwm63GrahbLkKtZZ48AeEkAEY4UM0Yv2vwPX9GKVbDk041mF326AZWSqtO
         RxMok5kXMLqI+/E1gMDEdjg7na8y0avOfVQcVQ8cP6DVzWqmgKtUULFz2BsMA8P1267S
         HZTdcFOqGmegS8+txG7ebDt42fJ8li6tT84iYKfWK54cnfOfQmc4DuTDl1auSBszjF/U
         YuXdL8ii4C6NIzVe/8vidJkNUUC08BVGbQU9ILO3pFSkCM1DxdcidzLpS+r7di6gCs0I
         XcyH7CR+Twg+PeU2drVKbozmrwp5LN4BwjoL24q0EPLZNguW5WfeNKqg+1VZR10vruzY
         0Jrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798220812; x=1798825612;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=m034SbyDiqSF+NYcLYnFe+ii7s5ylgn3FZ0KewABISE=;
        b=RuJ0ceDWyAJMRyp7KDNVPqi9tb4K4gCZrVS2Kx7tQR9ZW9Gviy59DnZGX/CisjVa6J
         7bpCsYfZSdk9rDRDkWJlCV8fPnRkqnuKARqmC9rzvkdX7fhDaufAYTpWJA4m9DQrFNhO
         JsYClxlqjf+1SsKZjYsDJIslkIpHAYR6ciyWMD6jIAMZvSav+1QvKxfMbUOkkPpntLb7
         LwAOAHmQRJ3Q2kyUx/cJBqc2S3KGLNB0R7eh/ayylLDVxV/QwM52sdtF4TmV+hCaeTFO
         QMLSAd0yAnzGzFtP6zz9bepzbIPQuf4n6Fq4jg+lgbWTUj4MNsg6KAgEmhZ8BXRijmt9
         HgpQ==
X-Forwarded-Encrypted: i=1; AL+hErHera2CmgYRzyBylgdklfXogoIPR1rnySa7/QdqtTGg93GEVdegM3BrW8Xxx4dyde/Zf3ppgI9F0A==@lists.linux.dev
X-Gm-Message-State: AB4q+uGGVsjfPKDqslGUWcK+eJzMs4LmvlJDEMKYK6JLK3HoSBBtiCgv
	Eg0aK7zOvlRtIBD65Do90sIW2qsIrxCpF+nco8qcV3n1AZjzb8hHYZoKSz7MwAspprg=
X-Gm-Gg: AZFdTZfcBu2YGfbRiaSKrxvOuTIAiIre+O93v1Dr7Ny5pE7wg5r1iA7un0QylJgLyzT
	cWvoZISIpevbvfpJOgbUc2JM5CPxcoq4HqnlhaBWGbQOjZaKt9hbtqsSFqVfUKHrHPhrD0AHf9M
	swjXdNYWlO4YRUGAUDCKEa+3NfXjdcKRCJLQUgutAnY6y/J4OhBWAdfw/cZxtpCSswNm5ZXZMZy
	5oszGyuXRmL+zJNa1NP+5q3wfkR0Gr1CZAA6/H0FbCE47wXETutFvdzie2Z9fAyxU9ITqKvB0TJ
	YtlxFEg4Oo47o19rywfZRTYw4FuZmOr0e3M4gqhLp/S3Uvpq7o+IwY/+VCmTae6noHyGj9PP7ih
	+mHAMIu4H2oLT+N0BMN1WXjeD5udYK/FhCwAZMoG+T5yJ/HhGQuGtOldV4M11g+qOG4X3PXH4Wa
	UAn48JyLrq1dZxLSSU6r/SQkrcKMjpWxJ4LCM5Y7Z6oWWdpoRp/nGvTxWl6f2uSgO0I33fkS18X
	PAVL/HLPF2NWvuM1IOWi5y2DcL7PQDWqNUgHBoeuqATfNHaqC2C/CCt3OL76o7RDh2Cd3Rsivs8
	IcMGRZmJo7niQsxghHCseRQkXiU2sdZeEmO2XJ6/X75DrC+58jenws9lkVJmdmpWLM9V/KZ9DwS
	mKIxMxkFVXzdKgAr8zOnmUg==
X-Received: by 2002:a05:6000:2502:b0:4ef:debc:4051 with SMTP id ffacd0b85a97d-4f00dbfcfe1mr21723810f8f.25.1798220812224;
        Fri, 25 Dec 2026 09:46:52 -0800 (PST)
Received: from grappa.linbit (62-99-137-214.static.upcbusiness.at. [62.99.137.214])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef02241455sm43495829f8f.23.2026.12.25.09.46.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 09:46:51 -0800 (PST)
Date: Fri, 25 Dec 2026 18:46:50 +0100
From: Lars Ellenberg <lars.ellenberg@linbit.com>
To: Jens Axboe <axboe@kernel.dk>, Alasdair Kergon <agk@redhat.com>,
	Mike Snitzer <snitzer@kernel.org>,
	Mikulas Patocka <mpatocka@redhat.com>,
	Benjamin Marzinski <bmarzins@redhat.com>
Cc: linux-block@vger.kernel.org, dm-devel@lists.linux.dev,
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org,
	Stefan Hajnoczi <stefanha@redhat.com>,
	Eric Blake <eblake@redhat.com>, Christoph Hellwig <hch@lst.de>,
	Ming Lei <tom.leiming@gmail.com>,
	Ville Baillie <ville@vmb-tech.com>
Subject: [RFC PATCH 2/9] loop: report holes of the backing file with
 SEEK_DATA and SEEK_HOLE
Message-ID: <d908b2bc88b754c3ee1e1b0f8b26723077978e24.1798220518.git.lars.ellenberg@linbit.com>
Mail-Followup-To: Jens Axboe <axboe@kernel.dk>,
	Alasdair Kergon <agk@redhat.com>, Mike Snitzer <snitzer@kernel.org>,
	Mikulas Patocka <mpatocka@redhat.com>,
	Benjamin Marzinski <bmarzins@redhat.com>,
	linux-block@vger.kernel.org, dm-devel@lists.linux.dev,
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org,
	Stefan Hajnoczi <stefanha@redhat.com>,
	Eric Blake <eblake@redhat.com>, Christoph Hellwig <hch@lst.de>,
	Ming Lei <tom.leiming@gmail.com>,
	Ville Baillie <ville@vmb-tech.com>
References: <cover.1798220518.git.lars.ellenberg@linbit.com>
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1798220518.git.lars.ellenberg@linbit.com>

A loop device over a sparse file reports all of its range as data, so
tools that copy or verify the device read and write the holes too.

Implement ->seek_hole_data() by asking the backing file, with lo_offset
and the device size applied. The query uses a second struct file that
loop_configure() opens from the backing file's path and credentials:
llseek() moves f_pos, and the user's backing file descriptor may still
be in use. If that open fails, the device does not support the query.
The device is open while the callback runs, so the file stays valid.

A read past the end of the backing file fails with an I/O error, so
that range is data, also when the backing file was truncated after
setup. A backing file without SEEK_DATA support (-EINVAL) is all data.
A backing block device answers through its own ->seek_hole_data() and
writes back its dirty page cache first, so stacked loop devices work.

Assisted-by: LLM
Signed-off-by: Lars Ellenberg <lars.ellenberg@linbit.com>
---
 drivers/block/loop.c | 52 +++++++++++++++++++++++++++++++++++++++++++-
 1 file changed, 51 insertions(+), 1 deletion(-)

diff --git a/drivers/block/loop.c b/drivers/block/loop.c
index 0754c2b0aea0..cf44d3a36c7f 100644
--- a/drivers/block/loop.c
+++ b/drivers/block/loop.c
@@ -58,6 +58,8 @@ struct loop_device {
 	char		lo_file_name[LO_NAME_SIZE];
 
 	struct file	*lo_backing_file;
+	/* second open of the backing file, so lseek() leaves the user's f_pos */
+	struct file	*lo_seek_file;
 	unsigned int	lo_min_dio_size;
 	unsigned int	lo_dio_mem_align;
 	struct block_device *lo_device;
@@ -985,6 +987,7 @@ static int loop_configure(struct loop_device *lo, blk_mode_t mode,
 			  const struct loop_config *config)
 {
 	struct file *file = fget(config->fd);
+	struct file *seek_file;
 	struct queue_limits lim;
 	int error;
 	loff_t size;
@@ -1002,6 +1005,12 @@ static int loop_configure(struct loop_device *lo, blk_mode_t mode,
 
 	is_loop = is_loop_device(file);
 
+	/* Without it, SEEK_DATA and SEEK_HOLE are not supported. */
+	seek_file = kernel_file_open(&file->f_path, O_RDONLY | O_LARGEFILE,
+				     file->f_cred);
+	if (IS_ERR(seek_file))
+		seek_file = NULL;
+
 	/* This is safe, since we have a reference from open(). */
 	__module_get(THIS_MODULE);
 
@@ -1060,6 +1069,7 @@ static int loop_configure(struct loop_device *lo, blk_mode_t mode,
 
 	lo->lo_device = bdev;
 	loop_assign_backing_file(lo, file);
+	lo->lo_seek_file = seek_file;
 
 	lim = queue_limits_start_update(lo->lo_queue);
 	loop_update_limits(lo, &lim, config->block_size);
@@ -1111,6 +1121,8 @@ static int loop_configure(struct loop_device *lo, blk_mode_t mode,
 	if (!(mode & BLK_OPEN_EXCL))
 		bd_abort_claiming(bdev, loop_configure);
 out_putf:
+	if (seek_file)
+		fput(seek_file);
 	fput(file);
 	/* This is safe: open() is still holding a reference. */
 	module_put(THIS_MODULE);
@@ -1120,13 +1132,15 @@ static int loop_configure(struct loop_device *lo, blk_mode_t mode,
 static void __loop_clr_fd(struct loop_device *lo)
 {
 	struct queue_limits lim;
-	struct file *filp;
+	struct file *filp, *seek_file;
 	gfp_t gfp = lo->old_gfp_mask;
 	int err;
 
 	spin_lock_irq(&lo->lo_lock);
 	filp = lo->lo_backing_file;
 	lo->lo_backing_file = NULL;
+	seek_file = lo->lo_seek_file;
+	lo->lo_seek_file = NULL;
 	spin_unlock_irq(&lo->lo_lock);
 	lo->clear_limits_reported = 0;
 
@@ -1188,6 +1202,8 @@ static void __loop_clr_fd(struct loop_device *lo)
 	 * lo_mutex triggers a circular lock dependency possibility warning as
 	 * fput can take open_mutex which is usually taken before lo_mutex.
 	 */
+	if (seek_file)
+		fput(seek_file);
 	fput(filp);
 }
 
@@ -1786,6 +1802,39 @@ static void lo_release(struct gendisk *disk)
 		__loop_clr_fd(lo);
 }
 
+/* Reads past the end of the backing file fail: report that range as data. */
+static loff_t lo_seek_hole_data(struct gendisk *disk, loff_t pos, int whence)
+{
+	struct loop_device *lo = disk->private_data;
+	loff_t offset = lo->lo_offset;
+	struct file *file;
+	loff_t ret, size;
+
+	if (READ_ONCE(lo->lo_state) != Lo_bound)
+		return -ENXIO;
+	/* Pairs with the wmb() before setting Lo_bound in loop_configure(). */
+	smp_rmb();
+	file = lo->lo_seek_file;
+	if (!file)
+		return -EOPNOTSUPP;
+
+	pos += offset;
+	ret = vfs_llseek(file, pos, whence);
+	if (ret == -EINVAL || ret == -EOPNOTSUPP)	/* no hole support */
+		ret = whence == SEEK_DATA ? pos : LLONG_MAX;
+	else if (ret == -ENXIO)
+		ret = LLONG_MAX;
+	else if (ret < 0)
+		return ret;
+
+	size = i_size_read(file->f_mapping->host);
+	if (whence == SEEK_DATA)
+		ret = max(min(ret, size), pos);
+	else if (ret >= size)
+		ret = LLONG_MAX;
+	return ret - offset;
+}
+
 static void lo_free_disk(struct gendisk *disk)
 {
 	struct loop_device *lo = disk->private_data;
@@ -1803,6 +1852,7 @@ static const struct block_device_operations lo_fops = {
 	.open =         lo_open,
 	.release =	lo_release,
 	.ioctl =	lo_ioctl,
+	.seek_hole_data = lo_seek_hole_data,
 #ifdef CONFIG_COMPAT
 	.compat_ioctl =	lo_compat_ioctl,
 #endif
-- 
2.53.0

