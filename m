Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798222284;
	b=rP8g+LVVYTI+XCwAQCRm2TMq7p6nCKg4Z+yPw5p7Um3z9HcCz2WEBmwD4aYj/qiOf5Y2
	 butcE5vF7Hd9UB4FVDriHdA5W85S0BmY8r3jLbgbUTQ2sR3Ji1oNxl89sLRaTCQU86x3d
	 IjVopGEQ/1TQOHEbPCQuYhZYB291i5gVCvIGSzVVputsC8Km6pgxJ5lH+B1XCO+ascQF9
	 OCjwMeBh3by/oHBtYa4kgSBMkxYVhP6nrFslXRGXKRxQ9iQ7SmHCCJml1fA/X8xkDh94G
	 nCNOh+uHM34Z7xcF42JyJJC62qlObL59Oqa0OyxuBYu70WoKORdpEcs4RYcnn2RaTzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798222284;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jkHuf+eXneeGfK1FZEs6mWkVjCnRaQ7R0OsAciyfL4U=;
	b=p/o1S9NzqTOs/oerLNc5MEHq8grFCxoGizd8KT0rL6AuzXMQw1N4DPbWxQHdGlkxGIy3
	 5YT2Yl1vLO+OzZtb6Q6crYBYiCuOMblghRrb1CzaF3HEk2qzxGUdXVyZiy6H7lsrTlc3s
	 ar9P1TGvFlSqtCSKExZsB/Yz/hpDcL3i3mkJ545gDe69pSy9WYUlpth7ELLNaj53HhYcV
	 OFMygmLcXkIDjwU9ie77hJ7N3QNp2BjCaRCGy3++yvrmkbSm0+IgjbMFww8Nqljfoz55a
	 O3YPnuEOKSYUpthT2XSV9cz6ElvRSjJwTe2u/qI3u3Vh/BflvNNai4WFoGex7IHLQKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jvMjZdCE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E617606A31A
	for <dm-devel@lists.linux.dev>; Fri, 25 Dec 2026 18:11:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jvMjZdCE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 47CC71F000D9;
	Fri, 25 Dec 2026 18:11:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798222283;
	bh=jkHuf+eXneeGfK1FZEs6mWkVjCnRaQ7R0OsAciyfL4U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jvMjZdCE2DD/MfqZPLHe63H0HK8xurLVX/46LU/b6UBCgKz0hFBRhPi61q+Yc4+KK
	 HAH5WxLJpRaLPUulwoWWQP+wFipAntyxNHZU7KDHINvUckfOFKx8zZk8CjGmoKo/Rq
	 OQ/St6r2/Lu6nV40kPSZuX2SaC6VJdXSH0sxc0hlxLMzNoj0J3B9HPqkYVuJ8x1wEK
	 1K4t2rFmU9zEBYpQnFUNB7SbYMwMEu81X5y0vC4uQEu6cxR4B3pDP9x1RZmQ/x8gqU
	 IABUN08VQj/A4+NeDCQA41IIU9yoyGfT9LfSRG6rEsdvAsDQKddfZB9lwn/73HRjwB
	 xXXziH7q1JJpA==
Message-ID: <sashiko-outbox-288391@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 9/9] loop: read the range past the end of the
 backing file as zeroes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lars Ellenberg" <lars.ellenberg@linbit.com>, "Jens Axboe" <axboe@kernel.dk>, "Alasdair
 Kergon" <agk@redhat.com>, "Mike Snitzer" <snitzer@kernel.org>, "Mikulas
 Patocka" <mpatocka@redhat.com>, "Benjamin Marzinski" <bmarzins@redhat.com>
Cc: dm-devel@lists.linux.dev, "Stefan Hajnoczi" <stefanha@redhat.com>, "Eric
 Blake" <eblake@redhat.com>, "Christoph Hellwig" <hch@lst.de>, "Ming Lei" <tom.leiming@gmail.com>, "Ville
 Baillie" <ville@vmb-tech.com>
In-Reply-To: <4aab309db8c529036f409e84efa754167e1c3662.1798220518.git.lars.ellenberg@linbit.com>
References: <cover.1798220518.git.lars.ellenberg@linbit.com>
 <4aab309db8c529036f409e84efa754167e1c3662.1798220518.git.lars.ellenberg@linbit.com>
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
Date: Fri, 25 Dec 2026 18:11:22 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] loop: lo_seek_hole_data() reports failing partial-sector EOF
  tail as a hole
- [Medium] loop: lo_seek_hole_data() drops SEEK_DATA via stale cached
  i_size_read()
- [Medium] loop: lo_seek_hole_data() reads lo_offset unlocked and before
  smp_rmb()
- [Medium] loop: lo_seek_hole_data() overflows pos + offset racing
  LOOP_SET_STATUS64
- [Low] loop: lo_seek_hole_data() calls vfs_llseek() concurrently
  without f_pos_lock
--

commit 381530071667a818aaff8e865b9171557ebb233f
Author: Lars Ellenberg <lars.ellenberg@linbit.com>

loop: read the range past the end of the backing file as zeroes

This commit changes lo_handle_short_io() so that a zero-length read at or
past the end of the backing file completes with zero-filled buffers instead
of an I/O error.  It also updates lo_seek_hole_data() to report that
post-EOF range as a hole rather than data.

> diff --git a/drivers/block/loop.c b/drivers/block/loop.c
> index cf44d3a36c7f7..52350caf1998f 100644
> --- a/drivers/block/loop.c
> +++ b/drivers/block/loop.c

[ ... ]

> @@ -1802,7 +1807,7 @@ static void lo_release(struct gendisk *disk)
>  		__loop_clr_fd(lo);
>  }
> =20
> -/* Reads past the end of the backing file fail: report that range as dat=
a. */
> +/* The range past the end of the backing file reads as zeroes: a hole. */
>  static loff_t lo_seek_hole_data(struct gendisk *disk, loff_t pos, int wh=
ence)
>  {
>  	struct loop_device *lo =3D disk->private_data;

[Severity: Medium]
Is lo->lo_offset read safely in lo_seek_hole_data() without locking and
before smp_rmb()?

drivers/block/loop.c:lo_seek_hole_data() {
	loff_t offset =3D lo->lo_offset;
	struct file *file;
	loff_t ret, size;

	if (READ_ONCE(lo->lo_state) !=3D Lo_bound)
		return -ENXIO;
	/* Pairs with the wmb() before setting Lo_bound in loop_configure(). */
	smp_rmb();
    ...
}

Because lo->lo_offset is loaded before checking Lo_bound and before
smp_rmb(), a concurrent seek racing with loop_configure() can see Lo_bound
and lo->lo_seek_file paired with a stale lo->lo_offset of 0.

Separately, loop_set_status() updates lo->lo_offset under lo->lo_mutex and
blk_mq_freeze_queue(), neither of which excludes lo_seek_hole_data():

CPU0                              CPU1
loop_set_status()                 lo_seek_hole_data()
  mutex_lock(&lo->lo_mutex)
  blk_mq_freeze_queue(...)
  loop_set_status_from_info()
    lo->lo_offset =3D ...             offset =3D lo->lo_offset;  <-- data r=
ace

This is a data race on all architectures and can produce a torn 64-bit
offset on 32-bit systems.

[ ... ]

> @@ -1820,19 +1825,17 @@ static loff_t lo_seek_hole_data(struct gendisk *d=
isk, loff_t pos, int whence)
> =20
>  	pos +=3D offset;
>  	ret =3D vfs_llseek(file, pos, whence);

[Severity: Low]
Can concurrent lseek() calls on the loop device race on
lo->lo_seek_file->f_pos?

Block device files do not set FMODE_ATOMIC_POS, so fdget_pos() does not
serialize lseek() on /dev/loopN, allowing multiple threads to enter
vfs_llseek() on the shared lo->lo_seek_file at the same time.  Backing
filesystems such as ext4 call vfs_setpos() after dropping
inode_lock_shared(), which performs unlocked 64-bit reads and writes of
file->f_pos in vfs_setpos_cookie(), causing KCSAN reports and torn 64-bit
writes on 32-bit systems.  Serializing with file->f_pos_lock would match
the VFS contract for shared files.

> +	size =3D i_size_read(file->f_mapping->host);
>  	if (ret =3D=3D -EINVAL || ret =3D=3D -EOPNOTSUPP)	/* no hole support */
> -		ret =3D whence =3D=3D SEEK_DATA ? pos : LLONG_MAX;
> +		ret =3D whence =3D=3D SEEK_DATA ? pos : size;
>  	else if (ret =3D=3D -ENXIO)
> -		ret =3D LLONG_MAX;
> +		ret =3D whence =3D=3D SEEK_DATA ? LLONG_MAX : pos;
>  	else if (ret < 0)
>  		return ret;
> =20
> -	size =3D i_size_read(file->f_mapping->host);
> -	if (whence =3D=3D SEEK_DATA)
> -		ret =3D max(min(ret, size), pos);
> -	else if (ret >=3D size)
> -		ret =3D LLONG_MAX;
> -	return ret - offset;
> +	if (whence =3D=3D SEEK_DATA && ret >=3D size)
> +		return LLONG_MAX;

[Severity: Medium]
Can this discard valid SEEK_DATA results when cached i_size is stale?

Filesystems that forward SEEK_DATA to a remote server or userspace daemon,
such as _nfs42_proc_llseek() and fuse_lseek(), return the reported offset
without refreshing inode->i_size.  If a backing file grows externally
within the loop device capacity while cached i_size lags behind,
vfs_llseek() returns a valid data offset ret >=3D size, and this check turns
it into LLONG_MAX (-ENXIO in bdev_seek_hole_data()).  Sparse-copy tools
using SEEK_DATA and SEEK_HOLE would then silently skip real data.

The same stale i_size_read() is also used on the -EINVAL / -EOPNOTSUPP
fallback path to report everything past cached size as a hole.  Note that
lo_calculate_size() already avoids i_size_read() for non-block backing
files for this reason.

> +	return max(ret, pos) - offset;
>  }

[Severity: Medium]
Does lo_seek_hole_data() report a failing partial-sector tail as a hole
when the backing file ends inside a sector?

When size - offset is not SECTOR_SIZE-aligned (for example, a backing file
truncated to 100 bytes with lo_offset =3D=3D 0), lo_handle_short_io() fails
reads of the containing logical block with -EIO because cmd->ret is
non-zero and unaligned.  Buffered reads also align down to
bdev_logical_block_size() in blkdev_iomap_begin(), so reading any byte in
that block fails with -EIO.

Because lo_seek_hole_data() uses the unaligned byte size, SEEK_HOLE and
SEEK_DATA report the post-EOF tail (or the entire logical block if [0, 100)
is a hole) as a hole.  This violates bdev_seek_hole_data()'s contract that
every reported hole reads as zeroes; rounding the hole boundary up past
any partial logical block would keep the failing block reported as data.

[Severity: Medium]
Can pos +=3D offset overflow signed loff_t when racing with
LOOP_SET_STATUS64 and return a bogus negative offset from lseek()?

loop_validate_status_from_info() permits lo_offset up to LLONG_MAX, and
loop_set_status() writes lo->lo_offset before loop_set_size() shrinks disk
capacity while lo_seek_hole_data() is not excluded:

CPU0                              CPU1
                                  bdev_seek_hole_data(..., pos, SEEK_HOLE)
                                    pos < bdev_nr_bytes(bdev)
loop_set_status()
  lo->lo_offset =3D LLONG_MAX
                                  lo_seek_hole_data()
                                    pos +=3D LLONG_MAX  <-- signed overflow
                                    vfs_llseek() -> -EINVAL / -EOPNOTSUPP
                                    ret =3D size
                                    return max(ret, pos) - LLONG_MAX
  loop_set_size(lo, 0)

On SEEK_HOLE with -EINVAL or -EOPNOTSUPP, ret becomes size >=3D 0 > pos, so
max(ret, pos) - offset evaluates to size - LLONG_MAX, a large negative
loff_t (or fake errno) that blkdev_seek_hole_data() and ksys_lseek()
return directly to userspace without updating file->f_pos.  On SEEK_HOLE
with -ENXIO (or SEEK_DATA with -EINVAL / -EOPNOTSUPP), ret =3D pos < 0 also
triggers signed underflow in max(ret, pos) - offset.  Checking
check_add_overflow(pos, offset, &pos) would avoid both.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1798220518.gi=
t.lars.ellenberg@linbit.com?part=3D9
