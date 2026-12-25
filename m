Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798220807;
	b=vbfy6JyuGgN3qFbuN5qnOHUC5Yi8u4P9sCt4NfDTqpwN/awSe1BOlPqM7dfg4bqJXLt4
	 Gu+9ou4xAXR6EuWOQG6htr1d2EJuXbUs51GPKYDHhd23/5rRgTu+1ReeB3A3ojTM63W2Z
	 BwVO9SDKmq1FQ25z87dSNjhCOme1Mt39Cr5XrNUzreLjPeuXV7CYXA7Wha4VfZUPZkeDU
	 9gvKd5wHTGbYpX1x63TlEztHgnDL7w2bMXa5GyA38F3/tG8cPPDgv3sBuZXx1IdlrWJ5d
	 Ue7CuRHxtvfBunHclwjwXxxRsuDmaq03VXgBFNHKQd+0hM2puLI4JXx2OXpKlfrfnQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798220807;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:Mail-Followup-To:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=YkM8MXFWkgUBuN/FbSh64hqJ38Crna3x2DYnEvsobIc=;
	b=29h2ZYsAYMat3gc9wYR/zPZ5PE5l0s+SMNJp6iM9ISMt9BWX9IVXpRtDzJuDpLxyB/Af
	 wXLhUIuJVGzrtKhtYthlVNRHxJU9iwUuZmmRJKs1PBrjrK2vfJBbn5rIAVIzu4Sm8m7/T
	 aT4WGPjvKa8y5Cs4s5s4/C4RQ93NksUBf6aQFmJxyj1MR92PU5WQYbFYDGBvipmW6VN/V
	 +wsoks8Xh4dvSKAtn/Suw+ByIm+AI3vtzy1j0HfQISbjhCKxcummrBPSIsMER+jU+1wmW
	 hso/x3ZbF0w9rbSbIxDyJUUvx0nC5uqfo0ZSjEjvblTqCcQsG/VJY1R1Kc8HPO0WocQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=je4nbd1B;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7B8D606A324
	for <dm-devel@lists.linux.dev>; Fri, 25 Dec 2026 17:46:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7B8D606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=je4nbd1B
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bd88ecdb6cso33896545e9.0
        for <dm-devel@lists.linux.dev>; Fri, 25 Dec 2026 09:46:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1798220805; x=1798825605; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YkM8MXFWkgUBuN/FbSh64hqJ38Crna3x2DYnEvsobIc=;
        b=je4nbd1BEe8ckX9UgY26vb51CmG/Xb6iGyCkr0vM+tS+u0eCKZJmWvv/CFRzeXq3Pb
         pGLJibw+kSj6mXeXyrh5/iZ3CH8MQPhXHbekjz7QYkW13q67SaG6S7ZojwBpt/SO2RBY
         XuS+gLx0AY0cnG+PH19nLCJv5OgSyCQpV0WCGnlaRWVnR+keTAXznzNXGPmwCNhTfdYc
         RjXWgUF9jvK1aCg0UU+JXfRnBpuHe+AIFmK8eh1JBk5bb/X33X88kOr8BRVQIm7zzT5P
         BsGQXYL/A29BAwviZHXBYXDJWHmcmQ/rm1IWZiSdnNdvoGP0IKT+7JfGZ5bgmU9fo5Rz
         okMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798220805; x=1798825605;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=YkM8MXFWkgUBuN/FbSh64hqJ38Crna3x2DYnEvsobIc=;
        b=LLIsizzqkZ1AGHn7lLNubT8GUmkMgrrZZK+Nu5tciM5nUQ+nDT8ERcUcmZU7wwLK6n
         joP+eIfZuHQqNuofJZSTOB2HDrM+Q1alRurmBwR2TVkWKwDCwGDxqb+MuQPcKkf5BHO9
         MkIOTTYEHL9k5xGNu6W2xaFn1ZlPRg8QBtlytdHtEdZ1dXxUAxG8wp95EJU99k6+aibd
         cOvDu7Im65i74M7P+C7pCylWLg+D6YaSa5Y6vZ9EnAzc+ALRlFGLnrLJHshvVaxQIufT
         IhJ3Ttj4xcIPhMgoFCcOzfDuzM92nXBVlRDI4Y5LMG3hzocSuiat0rNxhMh1yKzouWUB
         nUkg==
X-Forwarded-Encrypted: i=1; AL+hErH9x3FwEh41U8/gfbqoWoypCI0QGkkE+cDAW1KUQtM9N1sslX0IJ1vu/YsePIyqsFzleYyixngP0Q==@lists.linux.dev
X-Gm-Message-State: AB4q+uGnJDqlT11S+fsLckS8QjpqCFnB3OjchgIS5c2Q9k/oiugoJZXY
	wKjhtHMEGpVhnYcZBfGCEwx7UFcOmbVQppiXLN02G0Q1LVZEJCtLCWfkn71TyatqZmQ=
X-Gm-Gg: AZFdTZdD5EbnddbZ893/xAW06u4bh4M2gQkqDKYUK9Zc6gCUNKKmqQ4zYxynXvwt1Ny
	hL6NIfIOFYaP6E2rxP0fuEIQ1BBxeeFxOkY2f4JsKIwCrhx4FogJLvuFQyVa7JUJSEBVblJ3sLy
	f36qvq7qxK6TtlSL2PhGPOH/QBCoNBySy1aDc+T4iD/j0B+X2l3ls59dbQaxyODhj1NVaBciB45
	/ZcvNC5R8JFAFVNYeM6gmKDhDqoQLMYppgpmNii39pzmFj077aUEsxvNqeoU9RIDmJ1rZBHNhww
	jq75iUbnc5eUzhTGLfvBVVskytH0+anbdBIYk07Ze4HJ6/Wv5OFl0h0Yp/Vqpn4gmfEcZY9WhUa
	y8fxFkxWYxksytmwkrgGe27nBECmvn9n1i7a7Ym4s2Cf1z0dPH5PlDDCVLUSBMteYwKiAPqqlJh
	j+dLb+YyzdlEg7Mf9fVB6kwFu0VXRKRy1GmnWr0pJ6GZK2rYyTB8SIsZ0vE205juI8Fp0/4y/Is
	qZ6IYYm15+/TiSdtb8WY14MKqg+vjSB0MYxquDkP56hXd9en0ud4esIIqS8iXP6EtKz4KBdvi4d
	z1NtrKOiY55vvhAdcXUfPKOcgaI7mElvorIkPUqN46h4TAFi4NRepFs13jI4BfXkD3Nk3X4RaT+
	lV0gKl2x4Or1Ev8s9Q1XmEA==
X-Received: by 2002:a05:600d:82c5:b0:4bd:d328:8371 with SMTP id 5b1f17b1804b1-4bdd328864fmr182107495e9.9.1798220805227;
        Fri, 25 Dec 2026 09:46:45 -0800 (PST)
Received: from grappa.linbit (62-99-137-214.static.upcbusiness.at. [62.99.137.214])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2e934bsm501972165e9.3.2026.12.25.09.46.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 09:46:44 -0800 (PST)
Date: Fri, 25 Dec 2026 18:46:43 +0100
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
Subject: [RFC PATCH 1/9] block: support SEEK_DATA and SEEK_HOLE on block
 devices
Message-ID: <20f5b21075a420de4f2ecd187468b0767d9c116f.1798220518.git.lars.ellenberg@linbit.com>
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

lseek(SEEK_DATA/SEEK_HOLE) on a block device returns -EINVAL, so tools
like cp and qemu-img copy every byte of a thin or file-backed device.
Drivers such as loop and dm-thin know which ranges are unallocated.

Add ->seek_hole_data() to struct block_device_operations, and the
exported helper bdev_seek_hole_data() for lseek and stacked drivers.
The helper maps partition offsets to disk offsets, clamps the answer to
the partition, and returns -ENXIO at or past the end, as filesystems do.
A hole must read as zeroes and have no storage allocated; a driver may
report less hole than exists, never more.

blkdev_llseek() writes back dirty page cache from the start offset
before it asks the driver, so that a completed buffered write is not
reported as a hole. It keeps the mapping's error state for fsync.
Asking only the page cache for the hole range found by the driver would
avoid the writeback, but needs a retry loop for SEEK_HOLE.

A device without the callback returns -EOPNOTSUPP instead of -EINVAL.
Userspace can tell "not supported" from "no holes" and from an invalid
whence, and a stacked driver gets the same code from the helper.

Assisted-by: LLM
Signed-off-by: Lars Ellenberg <lars.ellenberg@linbit.com>
---
 block/bdev.c           | 56 ++++++++++++++++++++++++++++++++++++++++++
 block/fops.c           | 26 ++++++++++++++++++++
 include/linux/blkdev.h |  3 +++
 3 files changed, 85 insertions(+)

diff --git a/block/bdev.c b/block/bdev.c
index 09fb3ea7da49..cb38c1d133c0 100644
--- a/block/bdev.c
+++ b/block/bdev.c
@@ -156,6 +156,62 @@ int bdev_validate_blocksize(struct block_device *bdev, int block_size)
 }
 EXPORT_SYMBOL_GPL(bdev_validate_blocksize);
 
+/**
+ * bdev_seek_hole_data - find the next hole or data in a block device
+ * @bdev:	block device to query
+ * @pos:	byte offset into @bdev to start the search at
+ * @whence:	%SEEK_DATA or %SEEK_HOLE
+ *
+ * A hole is a range that reads as zeroes and has no storage allocated.
+ * Everything else is data. The driver may report less hole than exists, but
+ * never more. The answer includes all writes that completed before the call.
+ * Writes in the page cache of @bdev that are not yet written back are not
+ * seen; the caller has to write them back first if it needs them.
+ *
+ * The file position of @bdev, or of any file the driver uses, does not change.
+ *
+ * Drivers implement ->seek_hole_data() in &struct block_device_operations.
+ * It works on whole-disk offsets: @pos is checked to be inside the disk, and
+ * a return value at or past the disk size means "nothing found before the
+ * end". It may sleep. A driver loop that can cover a large range checks
+ * fatal_signal_pending() and returns -%EINTR. The block layer does not enter
+ * the request queue around the call, so the driver may send requests to its
+ * own queue to find the answer. As for the other block_device_operations, the
+ * driver keeps the data it uses valid until ->free_disk(), or protects it
+ * itself.
+ *
+ * Return: the offset of the first data (%SEEK_DATA) or hole (%SEEK_HOLE) at or
+ * after @pos. With %SEEK_HOLE and no hole before the end of @bdev, the size of
+ * @bdev. -%ENXIO if @pos is outside of @bdev, or with %SEEK_DATA if there is
+ * no data at or after @pos. -%EOPNOTSUPP if the driver does not report holes;
+ * a stacked driver then treats the range as data. Other negative errors come
+ * from the driver.
+ */
+loff_t bdev_seek_hole_data(struct block_device *bdev, loff_t pos, int whence)
+{
+	struct gendisk *disk = bdev->bd_disk;
+	loff_t start = (loff_t)bdev->bd_start_sect << SECTOR_SHIFT;
+	loff_t size = bdev_nr_bytes(bdev);
+	loff_t ret;
+
+	if (whence != SEEK_DATA && whence != SEEK_HOLE)
+		return -EINVAL;
+	if (!disk->fops->seek_hole_data)
+		return -EOPNOTSUPP;
+	if (pos < 0 || pos >= size ||
+	    start + pos >= bdev_nr_bytes(disk->part0))
+		return -ENXIO;
+
+	ret = disk->fops->seek_hole_data(disk, start + pos, whence);
+	if (ret < 0)
+		return ret;
+	ret = max(ret - start, pos);
+	if (ret >= size)
+		return whence == SEEK_DATA ? -ENXIO : size;
+	return ret;
+}
+EXPORT_SYMBOL_GPL(bdev_seek_hole_data);
+
 int set_blocksize(struct file *file, int size)
 {
 	struct inode *inode = file->f_mapping->host;
diff --git a/block/fops.c b/block/fops.c
index c55cd2ce4733..2a08caa563e8 100644
--- a/block/fops.c
+++ b/block/fops.c
@@ -585,6 +585,29 @@ const struct address_space_operations def_blk_aops = {
 };
 #endif /* CONFIG_BUFFER_HEAD */
 
+static loff_t blkdev_seek_hole_data(struct file *file, loff_t offset,
+				    int whence)
+{
+	struct block_device *bdev = I_BDEV(file->f_mapping->host);
+	int error;
+
+	if (!bdev->bd_disk->fops->seek_hole_data)
+		return -EOPNOTSUPP;
+	if (offset < 0 || offset >= bdev_nr_bytes(bdev))
+		return -ENXIO;
+
+	/* the driver does not see dirty page cache: write it back first */
+	error = filemap_fdatawrite_range(file->f_mapping, offset, LLONG_MAX);
+	if (error)
+		return error;
+	filemap_fdatawait_range_keep_errors(file->f_mapping, offset, LLONG_MAX);
+
+	offset = bdev_seek_hole_data(bdev, offset, whence);
+	if (offset < 0)
+		return offset;
+	return vfs_setpos(file, offset, MAX_LFS_FILESIZE);
+}
+
 /*
  * for a block special file file_inode(file)->i_size is zero
  * so we compute the size by hand (just as in block_read/write above)
@@ -593,6 +616,9 @@ static loff_t blkdev_llseek(struct file *file, loff_t offset, int whence)
 {
 	struct inode *bd_inode = bdev_file_inode(file);
 
+	if (whence == SEEK_DATA || whence == SEEK_HOLE)
+		return blkdev_seek_hole_data(file, offset, whence);
+
 	return fixed_size_llseek(file, offset, whence, i_size_read(bd_inode));
 }
 
diff --git a/include/linux/blkdev.h b/include/linux/blkdev.h
index 888da05da931..747ce61f013a 100644
--- a/include/linux/blkdev.h
+++ b/include/linux/blkdev.h
@@ -1668,6 +1668,8 @@ struct block_device_operations {
 			enum blk_unique_id id_type);
 	int (*init_dma_buf_io_ctx)(struct block_device *,
 				   struct dma_buf_io_ctx *);
+	/* contract: see bdev_seek_hole_data() */
+	loff_t (*seek_hole_data)(struct gendisk *disk, loff_t pos, int whence);
 	struct module *owner;
 	const struct pr_ops *pr_ops;
 	const struct blk_se_ops	*se_ops;
@@ -1720,6 +1722,7 @@ static inline void bio_end_io_acct(struct bio *bio, unsigned long start_time)
 }
 
 int bdev_validate_blocksize(struct block_device *bdev, int block_size);
+loff_t bdev_seek_hole_data(struct block_device *bdev, loff_t pos, int whence);
 int set_blocksize(struct file *file, int size);
 
 int lookup_bdev(const char *pathname, dev_t *dev);
-- 
2.53.0

