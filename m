Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798221749;
	b=XFWErETXNZUXwBI41Guq9d9UpZflRrFGR5Kc19YGFjEcOxWbOVPX0C2la8ZNlr7ITaoQ
	 yDxLSSGXfMrGntRmNwBucBlGff1zC6/ykJl0ObYG5/YFWjpajTXgnEzTOaVD3UAeYHDWS
	 9HGzHGEsumzuhNTrxuguYg1S9EuxkMUwzETuy4hcBy3y7fCgeD/SsLUKlwSpdIY1uPaQp
	 3bwEdtZxKXo1zhdpQFho1JFvQSfdJKHEwx7RFR1Mx76ckZUTjPsAXJJ+DbhaaqfLZFQAI
	 5GyKnE5i02VflBv6sXZpIWQtYgh0SLkQjTNuCQdJ1TzreVljojS0zKaQBa26vuEaWoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798221749;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=RFxHpuiGTakvwHYMgrX2z2trNnpWe6iwmDj1DimuD58=;
	b=RvAtcD92DhI6noAIpZCw+8TE2YDwkWNdRlgdwbdW7K5G3ZdgLUrWMSmo2DCQkWuGael7
	 Etp6EJWhCmj6wJgr8+hiRSKRDt6RO+iHbJ9oyEVgJ/YE0dZ4Hm4hnB5aiJfVVeRrJisx+
	 ivw5ZP1I+3RkD/ecM1ho7c0DfL/W4JDfge5zDCdvyZZ16njkImUi8pIc8S6Ah/TAzdZzt
	 kHVYfh2X6v9M3L+63BkoF2lP4ZPJSLsdQeNRyLa7SkAy6vkjKj2RRdJVvARRLwoaLlm9m
	 ukRCPr/YkHM2exBbEvvJfxE57LbeZ6i9pSvSSc+q3B878zj4K66iK4epGrfCGD9SufA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eErA2BGZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FEFD606A31A
	for <dm-devel@lists.linux.dev>; Fri, 25 Dec 2026 18:02:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eErA2BGZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A63A91F000D9;
	Fri, 25 Dec 2026 18:02:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798221749;
	bh=RFxHpuiGTakvwHYMgrX2z2trNnpWe6iwmDj1DimuD58=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=eErA2BGZuCJwtRU3j0o7jAPgvu52gFfilfFJz4Utdefdyi8dUSX3KiB/+S6jvKXNQ
	 /VMM0mATDV+pWv8Vk0zqPuOnQAQURRV3GFCbKCkJU9x1E1u/y6MfU3I4qiLiea5XpX
	 v8ahfH2NCWM1L6vbPangQl896+cPXcMk/7K4X0nTJ9Re38VVTUGz/RiyNq+1v2bnte
	 U9h8PIcWRgDKPvvr0nJyO/KJdagph9224mzGxyQUoKpyG+UcwLjgDRWuE4cQvN9POD
	 nE7es4I5dS5gqBJRqOFiSV4j05/+LxNpoMj/EUzwu+8wfi++GsOUQRIBQ93Toh+6p3
	 fJlHUFAQ2vTnw==
Message-ID: <sashiko-outbox-288387@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 2/9] loop: report holes of the backing file with
 SEEK_DATA and SEEK_HOLE
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lars Ellenberg" <lars.ellenberg@linbit.com>, "Jens Axboe" <axboe@kernel.dk>, "Alasdair
 Kergon" <agk@redhat.com>, "Mike Snitzer" <snitzer@kernel.org>, "Mikulas
 Patocka" <mpatocka@redhat.com>, "Benjamin Marzinski" <bmarzins@redhat.com>
Cc: dm-devel@lists.linux.dev, "Stefan Hajnoczi" <stefanha@redhat.com>, "Eric
 Blake" <eblake@redhat.com>, "Christoph Hellwig" <hch@lst.de>, "Ming Lei" <tom.leiming@gmail.com>, "Ville
 Baillie" <ville@vmb-tech.com>
In-Reply-To: <d908b2bc88b754c3ee1e1b0f8b26723077978e24.1798220518.git.lars.ellenberg@linbit.com>
References: <cover.1798220518.git.lars.ellenberg@linbit.com>
 <d908b2bc88b754c3ee1e1b0f8b26723077978e24.1798220518.git.lars.ellenberg@linbit.com>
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
Date: Fri, 25 Dec 2026 18:02:28 +0000

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [High] loop: unbounded stack recursion in lo_seek_hole_data() on
  stacked loop devices
- [Medium] loop: kernel_file_open() in loop_configure() breaks leases
  and fires fanotify
- [Medium] loop: lo_seek_hole_data() reports unreadable truncated tail
  sector as a hole
- [Medium] loop: unlocked and unordered read of lo_offset in
  lo_seek_hole_data()
- [Medium] loop: concurrent vfs_llseek() on shared lo_seek_file lacks
  f_pos_lock
- [Medium] loop: signed overflow in pos +=3D offset in lo_seek_hole_data()
- [Medium] loop: eager kernel_file_open() in loop_configure() adds setup
  overhead
- [Low] loop: lo_seek_hole_data() returns -ESPIPE when backing file
  lacks FMODE_LSEEK
--

commit a8a6c996f5dff50c55b3532858dd171fa0498f49
Author: Lars Ellenberg <lars.ellenberg@linbit.com>

loop: report holes of the backing file with SEEK_DATA and SEEK_HOLE

This patch implements ->seek_hole_data() for loop devices by opening a
second read-only struct file in loop_configure() and delegating
SEEK_DATA/SEEK_HOLE queries to vfs_llseek() with lo_offset applied.

> diff --git a/drivers/block/loop.c b/drivers/block/loop.c
> index 0754c2b0aea01..cf44d3a36c7f7 100644
> --- a/drivers/block/loop.c
> +++ b/drivers/block/loop.c

[ ... ]

> @@ -1002,6 +1005,12 @@ static int loop_configure(struct loop_device *lo, =
blk_mode_t mode,
> =20
>  	is_loop =3D is_loop_device(file);
> =20
> +	/* Without it, SEEK_DATA and SEEK_HOLE are not supported. */
> +	seek_file =3D kernel_file_open(&file->f_path, O_RDONLY | O_LARGEFILE,
> +				     file->f_cred);
> +	if (IS_ERR(seek_file))
> +		seek_file =3D NULL;
> +

[Severity: Medium]
Can opening a second read-only file here break active leases and trigger
fanotify hooks on every loop setup?

kernel_file_open() calls do_dentry_open() without O_NONBLOCK, so
break_lease() downgrades or revokes active F_WRLCK leases and blocks for
up to lease_break_time (self-blocking if the caller holds the lease on its
O_RDWR backing fd).

Keeping lo->lo_seek_file open also leaves inode->i_readcount elevated for
the device's lifetime, causing subsequent fcntl(F_SETLEASE, F_WRLCK) calls
on the backing file to fail with -EAGAIN.  Because
alloc_empty_file_noaccount() does not set FMODE_NONOTIFY, do_dentry_open()
also runs fsnotify_open_perm_and_set_mode(), emitting an extra blocking
FAN_OPEN_PERM event for an already-open fd.

[Severity: Medium]
Does calling kernel_file_open() unconditionally here add unnecessary open
and close overhead to every LOOP_CONFIGURE and LOOP_SET_FD?

Every setup pays a full second VFS open/close (such as NFSv4 OPEN/CLOSE
RPCs, FUSE_OPEN/FUSE_RELEASE upcalls, or bdev_open() ->
disk_block_events() calling cancel_delayed_work_sync() on backing block
devices) even when SEEK_DATA/SEEK_HOLE is never used or unsupported.

Because this runs before lo->lo_state !=3D Lo_unbound and validation checks,
concurrent losetup -f retries that fail with -EBUSY also pay the full open
and fput() round-trip before discarding seek_file.

[ ... ]

> @@ -1786,6 +1802,39 @@ static void lo_release(struct gendisk *disk)
>  		__loop_clr_fd(lo);
>  }
> =20
> +/* Reads past the end of the backing file fail: report that range as dat=
a. */
> +static loff_t lo_seek_hole_data(struct gendisk *disk, loff_t pos, int wh=
ence)
> +{
> +	struct loop_device *lo =3D disk->private_data;
> +	loff_t offset =3D lo->lo_offset;
> +	struct file *file;
> +	loff_t ret, size;
> +
> +	if (READ_ONCE(lo->lo_state) !=3D Lo_bound)
> +		return -ENXIO;
> +	/* Pairs with the wmb() before setting Lo_bound in loop_configure(). */
> +	smp_rmb();

[Severity: Medium]
Is reading lo->lo_offset here safe without synchronization or ordering
against loop_configure() and loop_set_status()?

lo->lo_offset is loaded before READ_ONCE(lo->lo_state) and smp_rmb(), so
it is not ordered against loop_configure().  While bound,
loop_set_status() updates lo->lo_offset under lo->lo_mutex and
blk_mq_freeze_queue(), but bdev_seek_hole_data() does not enter the
request queue and lo_seek_hole_data() takes neither lock:

CPU0                              CPU1
lo_seek_hole_data()               loop_set_status()
  offset =3D lo->lo_offset            blk_mq_freeze_queue(...)
                                    loop_set_status_from_info()
                                      lo->lo_offset =3D new_offset
  vfs_llseek(file, pos + offset)
  return ret - lo->lo_offset        loop_set_size(lo, new_size)
      <-- data race / reload

On 32-bit architectures the plain 64-bit load can tear, and without
READ_ONCE() or locking the compiler may reload lo->lo_offset after
vfs_llseek() or pair a new offset with an old disk size, reporting data as
a hole.

> +	file =3D lo->lo_seek_file;
> +	if (!file)
> +		return -EOPNOTSUPP;
> +
> +	pos +=3D offset;

[Severity: Medium]
Can pos +=3D offset overflow signed 64-bit arithmetic when racing with
LOOP_SET_STATUS64?

bdev_seek_hole_data() validates pos against bdev_nr_bytes() before calling
this callback, while loop_set_status() updates lo->lo_offset (up to
LLONG_MAX) before loop_set_size() shrinks the device.  On a sparse backing
file larger than LLONG_MAX / 2, a concurrent offset increase can make
pos + offset wrap negative.

vfs_llseek() then returns -ENXIO for SEEK_DATA, which is mapped to
LLONG_MAX, clamped to size, and returned as size - offset < 0 when
offset > size.  Because bdev_seek_hole_data() passes negative returns
straight back to userspace, values in -516..-512 (-ERESTART*) reach
arch_do_signal_or_restart() as internal syscall restart codes.  Checking
with check_add_overflow() would avoid this.

> +	ret =3D vfs_llseek(file, pos, whence);

[Severity: High]
Can synchronous vfs_llseek() calls overflow the kernel stack on deeply
stacked loop devices?

loop_validate_file() prevents cycles without capping nesting depth, and
normal loop I/O avoids synchronous recursion via lo->workqueue.  Here,
each stacked loop layer synchronously recurses through vfs_llseek() ->
blkdev_llseek() -> blkdev_seek_hole_data() -> bdev_seek_hole_data() ->
lo_seek_hole_data(), running filemap_fdatawrite_range() and
filemap_fdatawait_range_keep_errors() at every level.

Stacking a few dozen loop devices and issuing a single SEEK_DATA or
SEEK_HOLE lseek() exhausts the kernel stack and panics the kernel.

[Severity: Medium]
Can concurrent lseek(SEEK_DATA/SEEK_HOLE) calls race on
lo->lo_seek_file->f_pos?

Block devices do not set FMODE_ATOMIC_POS, so concurrent callers on
/dev/loopN enter lo_seek_hole_data() simultaneously.  Regular backing
files do set FMODE_ATOMIC_POS and expect callers sharing a struct file to
hold file->f_pos_lock; without it, vfs_setpos_cookie() performs unlocked
64-bit reads and writes on file->f_pos, causing a KCSAN data race and
torn stores on 32-bit architectures.

> +	if (ret =3D=3D -EINVAL || ret =3D=3D -EOPNOTSUPP)	/* no hole support */
> +		ret =3D whence =3D=3D SEEK_DATA ? pos : LLONG_MAX;
> +	else if (ret =3D=3D -ENXIO)
> +		ret =3D LLONG_MAX;
> +	else if (ret < 0)
> +		return ret;

[Severity: Low]
Should -ESPIPE from vfs_llseek() also be treated as no hole support?

loop_check_backing_file() accepts regular files that clear FMODE_LSEEK on
open (such as FUSE files with FOPEN_NONSEEKABLE or FOPEN_STREAM), for
which vfs_llseek() returns -ESPIPE.  Passing -ESPIPE through causes
lseek(SEEK_DATA/SEEK_HOLE) on the seekable loop device to fail with
-ESPIPE instead of reporting the range as data.

> +
> +	size =3D i_size_read(file->f_mapping->host);
> +	if (whence =3D=3D SEEK_DATA)
> +		ret =3D max(min(ret, size), pos);
> +	else if (ret >=3D size)
> +		ret =3D LLONG_MAX;
> +	return ret - offset;
> +}

[Severity: Medium]
Does comparing against byte-granular i_size report an unreadable truncated
tail sector as a hole?

If a sparse backing file is truncated mid-sector (for example to 500
bytes), reading sector 0 fails in lo_handle_short_io() with BLK_STS_IOERR
(-EIO).  Because lo_seek_hole_data() does not round the readable range
down to block/sector granularity, it reports that partial tail sector as a
hole, violating the bdev_seek_hole_data() contract that reported holes
read as zeroes.

Later commit "loop: read the range past the end of the backing file as
zeroes" resolves the sector-aligned partial logical-block case, but reads
of a mid-sector tail still fail with -EIO while being reported as a hole.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1798220518.gi=
t.lars.ellenberg@linbit.com?part=3D2
