Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798221655;
	b=bZIm1MOHs+hfDOg/sQCXb0TBx1t8i3jUZDcfnmpVtMiI3pH3qhr73ECgPlug+T6Ve2un
	 X2cbmrYQAtOjmRRTx6K3nK2o659eNfFs+1wayBFn5NIuCrU7nWfAuaHXJc4NqMvqlldV8
	 Srr73amjtUqZg20ucoJqLyJ1VHv9sdn+bRzyIR0HVoaNiucrua2J0eyim4kLbrZXzDhxJ
	 339ReUTYJZX1DuQu223PLhLEc0shDgHInOHfBIVnCUb8cgLxhp4YFN9b2kLdsO7WLGSxw
	 q4wNJsaNEZA5x6jGrWB/Yiu5jGoJqMnyp4gghhv/yJ7Ij9xvVapsmH5YuRPLweEH3ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798221655;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=QAwCxJ+pEXxEXn1LiviZth6fhNqbr4whHDg9Zc3V7gE=;
	b=X8ajCwJL4nDmqWuMdenkxerBQ3QxlxfExqu9MYKqzziw97TpN9lYaTa0+X6IMrA1u+i2
	 f/PlAQlnvKnujiZ+BxIq+Ydw6viKQcm3gDQB0MiGXYojMDvD1hQkyVCzltQfGKu6aiaW5
	 RnoQp0OsfjbSTPPpKQX4OElGn6HRY0THeLzYYMZMcc/QXH78k2iXtHnAGvZ/Qs1ItlNgc
	 0UNN5PApzpkuB8EFqzbl/EYDTWBbkfMcouQKMBamM9/1NbrkdTQusgrrA7t9zBWfOO39I
	 TcFqgXQr535ELQgC8VqK2npfAu8f4SP/Yvp0JCH3y0VHZO2axFKLrNsDm8+xaxv+tQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iuY98QnY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76372606A31A
	for <dm-devel@lists.linux.dev>; Fri, 25 Dec 2026 18:00:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iuY98QnY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 871DC1F000D9;
	Fri, 25 Dec 2026 18:00:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798221655;
	bh=QAwCxJ+pEXxEXn1LiviZth6fhNqbr4whHDg9Zc3V7gE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iuY98QnYiOH8n6iZKpidg244tiymv4Oac2bRBAZFxw2fZ7IH5YXdp5CTIUHJ2Bj/M
	 wi01f6axXE+0nKAiX22DyUXrR2p6lJ7QXBl8+6KvVMA+BROjsmdKnbh0DErPTO7y1F
	 9eYugUuYIRa19sUXw79VnIggJfNsJEf6+eAiF3xFBuu587KH1d/THy0uzuXIJhQzlB
	 yXrKXfk4JGBF8XUxCtsGjU2j2bU/ruXsq1ycL3D9JxbQvE+KTHh0tdv445Pawi8JLT
	 h11A5QfAv0CJvvdzfGDrEz8TH35usEWhrWomv+oS9lhIYJHp2xfgicgg1vHCt1neqZ
	 KEAp3iPIm6Edg==
Message-ID: <sashiko-outbox-288384@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 1/9] block: support SEEK_DATA and SEEK_HOLE on block
 devices
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lars Ellenberg" <lars.ellenberg@linbit.com>, "Jens Axboe" <axboe@kernel.dk>, "Alasdair
 Kergon" <agk@redhat.com>, "Mike Snitzer" <snitzer@kernel.org>, "Mikulas
 Patocka" <mpatocka@redhat.com>, "Benjamin Marzinski" <bmarzins@redhat.com>
Cc: dm-devel@lists.linux.dev, "Stefan Hajnoczi" <stefanha@redhat.com>, "Eric
 Blake" <eblake@redhat.com>, "Christoph Hellwig" <hch@lst.de>, "Ming Lei" <tom.leiming@gmail.com>, "Ville
 Baillie" <ville@vmb-tech.com>
In-Reply-To: <20f5b21075a420de4f2ecd187468b0767d9c116f.1798220518.git.lars.ellenberg@linbit.com>
References: <cover.1798220518.git.lars.ellenberg@linbit.com>
 <20f5b21075a420de4f2ecd187468b0767d9c116f.1798220518.git.lars.ellenberg@linbit.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Fri, 25 Dec 2026 18:00:54 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] block: blkdev_seek_hole_data() breaks lseek UAPI by returning
  EOPNOTSUPP
- [High] block: blkdev_seek_hole_data() ignores writeback error from
  fdatawait
- [Medium] block: bdev_seek_hole_data() mishandles EOF when disk is
  smaller than partition
- [Medium] block: TOCTOU race with resize and torn size reads in
  bdev_seek_hole_data()
- [Medium] block: blkdev_seek_hole_data() runs full-tail WB_SYNC_ALL
  writeback on seek
- [Medium] block: seek_hole_data() omits upper bound for partitions and
  segments
- [Low] block: blkdev_seek_hole_data() caps offset at MAX_LFS_FILESIZE
  on 32-bit
--

commit a757598069479e7cbce699f048f6f359c4ae5c4c
Author: Lars Ellenberg <lars.ellenberg@linbit.com>

block: support SEEK_DATA and SEEK_HOLE on block devices

This commit adds a ->seek_hole_data() callback to struct
block_device_operations, exports bdev_seek_hole_data() to translate and
clamp partition offsets, and wires SEEK_DATA and SEEK_HOLE into
blkdev_llseek().

> diff --git a/block/bdev.c b/block/bdev.c
> index 09fb3ea7da496..cb38c1d133c00 100644
> --- a/block/bdev.c
> +++ b/block/bdev.c

[ ... ]

> +loff_t bdev_seek_hole_data(struct block_device *bdev, loff_t pos, int wh=
ence)
> +{
> +	struct gendisk *disk =3D bdev->bd_disk;
> +	loff_t start =3D (loff_t)bdev->bd_start_sect << SECTOR_SHIFT;
> +	loff_t size =3D bdev_nr_bytes(bdev);
> +	loff_t ret;
> +
> +	if (whence !=3D SEEK_DATA && whence !=3D SEEK_HOLE)
> +		return -EINVAL;
> +	if (!disk->fops->seek_hole_data)
> +		return -EOPNOTSUPP;
> +	if (pos < 0 || pos >=3D size ||
> +	    start + pos >=3D bdev_nr_bytes(disk->part0))
> +		return -ENXIO;
> +
> +	ret =3D disk->fops->seek_hole_data(disk, start + pos, whence);
> +	if (ret < 0)
> +		return ret;
> +	ret =3D max(ret - start, pos);
> +	if (ret >=3D size)
> +		return whence =3D=3D SEEK_DATA ? -ENXIO : size;
> +	return ret;
> +}

[Severity: Medium]
Does bdev_seek_hole_data() mishandle a driver EOF return when disk->part0
has been shrunk smaller than the partition?

set_capacity() updates only disk->part0 without resizing existing
partitions, so start + size can exceed bdev_nr_bytes(disk->part0).  When
nothing is found before the end of the disk, ->seek_hole_data() returns
disk_size, and ret - start is then smaller than the partition size.

SEEK_DATA would return disk_size - start as valid data instead of -ENXIO,
and SEEK_HOLE would report a zero-filled hole past the end of the disk
where reads fail with -EIO.  Clamping size to
bdev_nr_bytes(disk->part0) - start would handle this.

[Severity: Medium]
Can a concurrent disk shrink or removal race with bdev_seek_hole_data()
across the sleeping ->seek_hole_data() call?

CPU0                                CPU1
bdev_seek_hole_data(bdev, 5G, ...)
  size =3D bdev_nr_bytes(bdev) // 10G
  pos < size, start+pos < disk_size
                                    set_capacity(disk, 1G)
  ->seek_hole_data(disk, 5G, ...)
    // past end; returns 1G (EOF)
  ret =3D max(1G - 0, 5G)      // 5G
  ret < size (10G)           <-- returns 5G past shrunk disk

This passes a pos past the current disk capacity despite the documented
precondition, and clamping the driver's EOF return up to pos against the
stale size snapshot turns EOF into a valid in-bounds hit.  A concurrent
bdev_resize_partition() shrink can similarly return an offset past the
resized partition.

In addition, both bdev_seek_hole_data() and blkdev_seek_hole_data() read
64-bit bd_nr_sectors unlocked via bdev_nr_bytes() instead of
i_size_read(BD_INODE(bdev)), allowing torn 64-bit reads on 32-bit SMP.

> diff --git a/block/fops.c b/block/fops.c
> index c55cd2ce4733d..2a08caa563e83 100644
> --- a/block/fops.c
> +++ b/block/fops.c
> @@ -585,6 +585,29 @@ const struct address_space_operations def_blk_aops =
=3D {
>  };
>  #endif /* CONFIG_BUFFER_HEAD */
> =20
> +static loff_t blkdev_seek_hole_data(struct file *file, loff_t offset,
> +				    int whence)
> +{
> +	struct block_device *bdev =3D I_BDEV(file->f_mapping->host);
> +	int error;
> +
> +	if (!bdev->bd_disk->fops->seek_hole_data)
> +		return -EOPNOTSUPP;

[Severity: High]
Does returning -EOPNOTSUPP here break the existing lseek(2) UAPI for
block devices that do not implement ->seek_hole_data()?

Previously blkdev_llseek() delegated to fixed_size_llseek(), which
returned -EINVAL for SEEK_DATA and SEEK_HOLE, matching
Documentation/filesystems/porting.rst.  Userspace tools such as cp, tar,
and qemu-img that probe SEEK_DATA/SEEK_HOLE and fall back only on EINVAL
can treat EOPNOTSUPP as a hard failure on every unsupported block device.

bdev_seek_hole_data() can still return -EOPNOTSUPP for stacked drivers
while blkdev_seek_hole_data() returns -EINVAL (or falls back to all-data
semantics) to userspace.

> +	if (offset < 0 || offset >=3D bdev_nr_bytes(bdev))
> +		return -ENXIO;
> +
> +	/* the driver does not see dirty page cache: write it back first */
> +	error =3D filemap_fdatawrite_range(file->f_mapping, offset, LLONG_MAX);
> +	if (error)
> +		return error;

[Severity: Medium]
Won't running filemap_fdatawrite_range() and waiting up to LLONG_MAX on
every seek force full-tail WB_SYNC_ALL writeback stalls?

Even a single lseek(fd, 0, SEEK_DATA) when offset 0 already has data
stalls behind flushing all dirty page cache on the device.  Under
concurrent buffered writes, extent-scanning loops in cp or qemu-img
degrade into O(N) full-tail sync barriers that break writeback coalescing
and trigger premature thin-pool allocation.

Because bdev->bd_mapping is local, querying the page cache with
mapping_seek_hole_data() as fs/iomap/seek.c does would avoid flushing on
seek.

> +	filemap_fdatawait_range_keep_errors(file->f_mapping, offset, LLONG_MAX);
> +
> +	offset =3D bdev_seek_hole_data(bdev, offset, whence);

[Severity: High]
Should blkdev_seek_hole_data() check the return value of
filemap_fdatawait_range_keep_errors()?

filemap_fdatawrite_range() submits bios asynchronously and usually
returns 0 even when writeback fails with -ENOSPC on a full thin pool or
-EIO.  Ignoring the wait error proceeds to bdev_seek_hole_data(), where
the driver sees no allocated storage and reports the buffered range as a
hole even though the page cache holds non-zero data, causing sparse-copy
tools like cp or qemu-img to silently drop data.

Sampling the error state with filemap_sample_wb_err() before writeback
and checking filemap_check_wb_err() after waiting would propagate
writeback failures without consuming file->f_wb_err for fsync().

> +	if (offset < 0)
> +		return offset;
> +	return vfs_setpos(file, offset, MAX_LFS_FILESIZE);
> +}

[Severity: Low]
Will passing MAX_LFS_FILESIZE to vfs_setpos() reject valid offsets above
16 TiB on 32-bit kernels?

On 32-bit systems MAX_LFS_FILESIZE is ((loff_t)ULONG_MAX << PAGE_SHIFT),
which is smaller than valid block device capacities, whereas
blkdev_llseek() passes i_size_read(bd_inode) for SEEK_SET, SEEK_CUR, and
SEEK_END.  On a >16 TiB device with no holes, lseek(fd, 0, SEEK_HOLE)
would fail with -EINVAL instead of returning the device size.

> diff --git a/include/linux/blkdev.h b/include/linux/blkdev.h
> index 888da05da9310..747ce61f013a6 100644
> --- a/include/linux/blkdev.h
> +++ b/include/linux/blkdev.h
> @@ -1668,6 +1668,8 @@ struct block_device_operations {
>  			enum blk_unique_id id_type);
>  	int (*init_dma_buf_io_ctx)(struct block_device *,
>  				   struct dma_buf_io_ctx *);
> +	/* contract: see bdev_seek_hole_data() */
> +	loff_t (*seek_hole_data)(struct gendisk *disk, loff_t pos, int whence);

[Severity: Medium]
Should ->seek_hole_data() and bdev_seek_hole_data() take an upper bound
(end offset or length) for partitions and stacked segments?

Without a bound, querying a partition with no matching hole or data
inside [pos, size) makes the driver scan past the partition end across
sibling partitions all the way to the end of disk->part0.  Any negative
error hit outside the partition is returned to the partition opener
before bdev_seek_hole_data() clamps the offset, breaking partition
isolation.

For stacked devices with many linear segments over a sparse PV, each
segment without a hit also scans to the end of the underlying device,
turning a single seek into an O(N^2) metadata walk.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1798220518.gi=
t.lars.ellenberg@linbit.com?part=3D1
