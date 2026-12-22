Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797953969;
	b=Z5WWkYLLjKxETkpCODrNQGaOGi3LvL9VXqJHdxpPEgKV2vV+wW2vUwibyWo6TI4mAUob
	 FSt0T4obsuY/y+6TOcTYmmlNngVnkhbIpGQUJQ23grnxRwyLtoCv2siATO20ehZjuXBgK
	 ERCMN8x25Wtr+KHlfyOicY+ZUqc/Xesku4eqB9kfGK3TGcOybJWzfQED61nUcqbRjzLid
	 WiJi5AMiEIHguBjXqMA/v0PBYtydUBPETfgung1qLchUm37tDNQVcOUOv9wQLYN23i/MF
	 GMtSPJpumurNdt2gzJKeC+WlfT51OMRemHi4iKwBWjK5ujHHCRdTCY8EWlhvdFBi2Lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797953969;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=u9ztV3Me54Ikw7s8AflkOf23m9S7LK96m6Mo/njglK0=;
	b=LsQLvuiGkk35QvxGjTH3VZ6XiO9+23vL77FP+EvvSiAJ88IoD6f+GOrKYKxsvzVdT5ru
	 hagSD+KhcuWhlr4bJMK5ta2MPK8feTGrPFnH9zB1JdDoC6EYRmYCet4RUoW7ojC1AuV1H
	 BV8jnuhtB2pLiGp6UzW+jSO+4qRyb3UxJCJSh4FsZnzynjY99IRAIoWtibItcb0C7CfBR
	 2V7s0vspPCbWDykwy4GRwTHwyfk5kPP492QD6uNtM71ModJ9B4l/osb41pl8AEXrG8A/7
	 DG08e6E1B9IvUdNNZzsYA+mpWEWUbQxTi+Vf1hIb2equFZXmSlwaXmKWZHcaqnQ4dJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="mswk/ZP/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B15C606A31A
	for <dm-devel@lists.linux.dev>; Tue, 22 Dec 2026 15:39:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mswk/ZP/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0D2821F000D9;
	Tue, 22 Dec 2026 15:39:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797953969;
	bh=u9ztV3Me54Ikw7s8AflkOf23m9S7LK96m6Mo/njglK0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mswk/ZP/ZWIY5gOV7TP+mniqV3D0VA2Ioq1j7b8A8NlcqLeCu92UconIDgCJqQY+D
	 LUqnzIJy6hJpMvkmAbz/y099Eq9fINkbHI3hcvvXylm0RoZk4tAuBB3YwUf3LEeQ9E
	 6QsChqPtEocAZee4Swz/DIbO4fEGoknHwrrttFeqL9lPxDdkBGe7JS3w6RRM8LNv08
	 4kB56o/feFzH6mdwygbMg6gEyxC/qoA6rWTpevmzLxbdtGmTkfHWc0W/NsiQG1dtkx
	 MG4OloY1nhpPIfQWbq59Q7criKA1YEf7vSfXywPowNuOH56WSV5SS9XhkrC8M7Z6o3
	 SmjEIbqTj9plg==
Message-ID: <sashiko-outbox-284538@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] dm mpath: set per_io_data_size to full per-bio-data
 size
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zhucheng Zhong" <249707737z@gmail.com>, "Greg KH" <gregkh@linuxfoundation.org>
Cc: dm-devel@lists.linux.dev, "Alasdair Kergon" <agk@redhat.com>, "Mike
 Snitzer" <snitzer@kernel.org>, "Mikulas Patocka" <mpatocka@redhat.com>, "Johan
 Hovold" <johan@kernel.org>
In-Reply-To: <CAFme0ORgJtRMPqJeV4w28hLkeqXirZ_okdH6X7-uUF29oppXng@mail.gmail.com>
References: <CAFme0OQa+t4z6GwaKbtg1x+xT3uFY20RH567K_axTS83px3Ygg@mail.gmail.com>
 <2026122125-playlist-hacksaw-dc09@gregkh>
 <CAFme0OQhEYfFfgpKp0vWqSe=x=VkNu1=a27i48+k_T=Snxw=yA@mail.gmail.com>
 <2026122259-fable-autopilot-84a4@gregkh>
 <aypHoj6oaTQ4Va56@hovoldconsulting.com>
 <aypMiWMWAEACeNXE@hovoldconsulting.com>
 <CAFme0OTKghZpECAZFfXv0RFYU8xSZdj96XStyTvHEQVaeba3Hg@mail.gmail.com>
 <ayqQaBqH0du9DZ44@hovoldconsulting.com>
 <CAFme0ORgJtRMPqJeV4w28hLkeqXirZ_okdH6X7-uUF29oppXng@mail.gmail.com>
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
Date: Tue, 22 Dec 2026 15:39:28 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] dm mpath: unconditional per_io_data_size inflates
  request-based cmd_size
- [Medium] dm mpath: obsolete per_io_data_size workaround in
  multipath_ctr()
- [Low] dm mpath: malformed and inaccurate Fixes trailer in commit
  message
--

commit 55da6c3cc207fd255402a0530282d67572034a04
Author: Zhucheng Zhong <249707737z@gmail.com>

> dm mpath: set per_io_data_size to full per-bio-data size
>
> multipath_init_per_bio_data() unconditionally uses the full per-bio-data
> size:
>
>         return dm_per_bio_data(bio, multipath_per_bio_data_size());
>
> i.e. sizeof(struct dm_mpath_io) + sizeof(struct dm_bio_details)
> (24 + 64 =3D 88 bytes), and then calls dm_bio_record() on the
> struct dm_bio_details that follows struct dm_mpath_io.
>
> multipath_ctr() however only sets ti->per_io_data_size to that value
> when m->queue_mode =3D=3D DM_TYPE_BIO_BASED; otherwise it sets
> ti->per_io_data_size =3D sizeof(struct dm_mpath_io) (24).
>
> The two can disagree because dm_table_determine_type() inherits the live
> table's type when the new table has no data devices, and multipath is a
> hybrid target (it provides both .map and .clone_and_map_rq). A multipath
> table with zero priority groups loaded on a device whose live table is
> bio-based gets t->type =3D DM_TYPE_BIO_BASED from the inheritance while
> m->queue_mode is still DM_TYPE_REQUEST_BASED. per_io_data_size stays 24,
> but multipath_init_per_bio_data() writes 88 bytes into the bio's
> per-bio-data (bioset bio-264) -> 64-byte slab-out-of-bounds write:
>
>   BUG: KASAN: slab-out-of-bounds in multipath_map_bio+0x43f/0x450
>   Write of size 8 ...
>   The buggy address is located 64 bytes to the right of
>    allocated 264-byte region
>
> Fix this by always setting ti->per_io_data_size to
> multipath_per_bio_data_size().
>
> Reproduced on v7.4 (KASAN+KCOV build, same config) and on 6.12.121;
> with the patch applied the same reproducer no longer triggers KASAN.
> The reproducer only reaches the path via the device-mapper ioctl
> interface, so it requires CAP_SYS_ADMIN.
>
> Fixes: e83068a5faaf ("dm mpath: add optional \"queue_mode\" feature")
> Reported-by: Zhucheng Zhong <249707737z@gmail.com>
> Signed-off-by: Zhucheng Zhong <249707737z@gmail.com>

[Severity: Low]
The Fixes tag escapes the inner quotes, which does not match the subject
of e83068a5faaf ("dm mpath: add optional "queue_mode" feature").

e83068a5faaf also did not introduce the described bug.  Unconditional
live-table type inheritance came from 6936c12cf809 ("dm table: fix
'all_blk_mq' inconsistency when an empty table is loaded").

The per_io_data_size split between queue modes was introduced by
bf661be1fcf9 ("dm mpath: remove bio-based bloat from struct dm_mpath_io").

> diff --git a/drivers/md/dm-mpath.c b/drivers/md/dm-mpath.c
> index d2e94b96d2e44..ad8d3bc4e79d4 100644
> --- a/drivers/md/dm-mpath.c
> +++ b/drivers/md/dm-mpath.c
> @@ -1266,10 +1266,11 @@ static int multipath_ctr(struct dm_target *ti, un=
signed int argc, char **argv)
>  	ti->num_flush_bios =3D 1;
>  	ti->num_discard_bios =3D 1;
>  	ti->num_write_zeroes_bios =3D 1;
> -	if (m->queue_mode =3D=3D DM_TYPE_BIO_BASED)
> -		ti->per_io_data_size =3D multipath_per_bio_data_size();
> -	else
> -		ti->per_io_data_size =3D sizeof(struct dm_mpath_io);
> +	/*
> +	 * multipath_init_per_bio_data() always uses
> +	 * multipath_per_bio_data_size() bytes, independent of the queue mode.
> +	 */

[Severity: Medium]
Is this workaround still needed now that 414d5e62cc15 ("dm table: don't
inherit live table's type for request-based tables") already removed
live-table type inheritance in dm_table_determine_type()?

With 414d5e62cc15 in place, an empty request-based multipath table keeps
DM_TYPE_REQUEST_BASED and table_load() rejects loading it onto a bio-based
device with -EINVAL.  multipath_init_per_bio_data() is therefore never
reached unless m->queue_mode is DM_TYPE_BIO_BASED.

On older stable trees without 414d5e62cc15, enlarging per_io_data_size
still leaves process_queued_io_list() calling dm_mq_kick_requeue_list() on
a bio-based queue with uninitialized requeue_work.  Backporting
414d5e62cc15 fixes the root cause instead.

> +	ti->per_io_data_size =3D multipath_per_bio_data_size();

[Severity: Medium]
Does setting ti->per_io_data_size unconditionally inflate cmd_size for
every request-based multipath device?

dm_mq_init_request_queue() adds immutable_tgt->per_io_data_size directly
to md->tag_set->cmd_size, so including struct dm_bio_details adds 56 to 64
unused bytes to every preallocated blk-mq request and reverts bf661be1fcf9
("dm mpath: remove bio-based bloat from struct dm_mpath_io").

In blk_mq_alloc_rqs(), that extra cacheline per request is multiplied by
DM_MQ_QUEUE_DEPTH (2048) per hardware queue and scheduler tag pool,
wasting 128 KiB of pinned memory per LUN at default settings (up to 4 MiB
at 32 hardware queues) and reducing request packing density per page.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/CAFme0ORgJtRMPqJeV4=
w28hLkeqXirZ_okdH6X7-uUF29oppXng@mail.gmail.com?part=3D1
