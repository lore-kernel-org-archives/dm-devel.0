Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797959748;
	b=Nt3AZujEvHwFqic2+y3ClFU1IWTdszSH5M9h4tshfPwobY0SMD0dXeOwE6yNsVAvADMp
	 Vbfsr7bUxSy1Ls24vUDTh8fXJVNV0+K9FQc1J4pKFZbswJrDVtHh5mK2wzKP9tY9wfkvL
	 AG+lpUmldSswbYMNjiqYs2uuOF24lP416H0DgjHyhacdzA2b0tYgQ7MHHMnyOKYQNkXV5
	 a9RAEUW8v4SlTD4Vfr/MncVoa197TMsgjxgJWwho3iqJvlwS5qj6O27wqch0dfiDsLhj4
	 gk6kYa85aleVSZdFTPiqY82PQeE/BmQu11I6VpN9zE14PyNJMzYbdvSmQ/zKM38OahQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797959748;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=em1CVtRFGlL1MHpiVEOUvifhlvjCL8orXdSyyMIP7V8=;
	b=xxBmTsj3d/daT9xBU5IMAKUrXcuK6mnGSxrqS9q6haf0Kqz6Laq8Kj7y9ps5rrZ0gdrQ
	 snSl3t2vo1Yw5WVBMzNWLOwmxJnfLd0SZiOA/rtBL3SLbT3/h50W6f8ieXJhV0ik2c0dO
	 arhJOZ6kUTMyqKKUQwMp8jATgkhoOrC+R4BdPnX+KmgDxMzYhTjsQ7iIITgeG9/Ewqqqf
	 1KGPgbWk3KcW8XI3CZDEV84mn/LfgjguhD59qZDsCV3Vuex/K8DHWTxWzKlPQw/qOJhj1
	 Gv1OhdAymwyKYIyUVzj6Q1iKgYwwDfLxU8xCPVwv3AwthaaeSE2zej+xd2UTvYDxk2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=izbbLCmj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F528606A339
	for <dm-devel@lists.linux.dev>; Tue, 22 Dec 2026 17:15:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=izbbLCmj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 38E6D1F000DC;
	Tue, 22 Dec 2026 17:15:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797959748;
	bh=em1CVtRFGlL1MHpiVEOUvifhlvjCL8orXdSyyMIP7V8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=izbbLCmj6lJYrkzVxKxYzpbI2saqOXkhIYB0m2rrT55Cke/10FpDjqm4wiqGAswQF
	 1iccBpgxw7NWZzQwmZQAgNkBiBBi4XEUxh7BtacTc4tkXsAweZ/brYPxbBDtuarwmv
	 gvmDspuiymmpRNq0XTAAmynwlRzSkjQd+Ylk40Cxyg/XJhdEiFI3P3kQ9cWKAhlgcM
	 I32bpzuRlNeQb0IpGai8WCJkT6yy01crToY5Hy4D8EVs8UNYaoOheSvOygUiDEURft
	 uMBrnpbAEVqnvtk6z9zntsCJJOUVlanWhPbUpNSL39FEV8YHigxl7OCRHd3f6yxkVr
	 ImBQn2PKwSQhg==
Date: Tue, 22 Dec 2026 12:15:47 -0500
From: Mike Snitzer <snitzer@kernel.org>
To: Zhucheng Zhong <249707737z@gmail.com>
Cc: Greg KH <gregkh@linuxfoundation.org>, dm-devel@lists.linux.dev,
	Alasdair Kergon <agk@redhat.com>,
	Mikulas Patocka <mpatocka@redhat.com>,
	Johan Hovold <johan@kernel.org>
Subject: Re: [PATCH v3] dm mpath: set per_io_data_size to full per-bio-data
 size
Message-ID: <ayqwQxouZ4EpeUM1@kernel.org>
References: <CAFme0OQa+t4z6GwaKbtg1x+xT3uFY20RH567K_axTS83px3Ygg@mail.gmail.com>
 <2026122125-playlist-hacksaw-dc09@gregkh>
 <CAFme0OQhEYfFfgpKp0vWqSe=x=VkNu1=a27i48+k_T=Snxw=yA@mail.gmail.com>
 <2026122259-fable-autopilot-84a4@gregkh>
 <aypHoj6oaTQ4Va56@hovoldconsulting.com>
 <aypMiWMWAEACeNXE@hovoldconsulting.com>
 <CAFme0OTKghZpECAZFfXv0RFYU8xSZdj96XStyTvHEQVaeba3Hg@mail.gmail.com>
 <ayqQaBqH0du9DZ44@hovoldconsulting.com>
 <CAFme0ORgJtRMPqJeV4w28hLkeqXirZ_okdH6X7-uUF29oppXng@mail.gmail.com>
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
In-Reply-To: <CAFme0ORgJtRMPqJeV4w28hLkeqXirZ_okdH6X7-uUF29oppXng@mail.gmail.com>

On Tue, Dec 22, 2026 at 07:27:26AM -0800, Zhucheng Zhong wrote:
> multipath_init_per_bio_data() unconditionally uses the full per-bio-data
> size:
> 
> 	return dm_per_bio_data(bio, multipath_per_bio_data_size());
> 
> i.e. sizeof(struct dm_mpath_io) + sizeof(struct dm_bio_details)
> (24 + 64 = 88 bytes), and then calls dm_bio_record() on the
> struct dm_bio_details that follows struct dm_mpath_io.
> 
> multipath_ctr() however only sets ti->per_io_data_size to that value
> when m->queue_mode == DM_TYPE_BIO_BASED; otherwise it sets
> ti->per_io_data_size = sizeof(struct dm_mpath_io) (24).
> 
> The two can disagree because dm_table_determine_type() inherits the live
> table's type when the new table has no data devices, and multipath is a
> hybrid target (it provides both .map and .clone_and_map_rq). A multipath
> table with zero priority groups loaded on a device whose live table is
> bio-based gets t->type = DM_TYPE_BIO_BASED from the inheritance while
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
> ---
> Changes in v3:
>  - regenerated with git format-patch; no line exceeds 78 columns,
>    so it is not line-wrapped in transit; checked with git am.
> 
>  drivers/md/dm-mpath.c | 8 ++++----
>  1 file changed, 4 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/md/dm-mpath.c b/drivers/md/dm-mpath.c
> index d2e94b96d2e4..ad8d3bc4e79d 100644
> --- a/drivers/md/dm-mpath.c
> +++ b/drivers/md/dm-mpath.c
> @@ -1266,10 +1266,11 @@
>  	ti->num_flush_bios = 1;
>  	ti->num_discard_bios = 1;
>  	ti->num_write_zeroes_bios = 1;
> -	if (m->queue_mode == DM_TYPE_BIO_BASED)
> -		ti->per_io_data_size = multipath_per_bio_data_size();
> -	else
> -		ti->per_io_data_size = sizeof(struct dm_mpath_io);
> +	/*
> +	 * multipath_init_per_bio_data() always uses
> +	 * multipath_per_bio_data_size() bytes, independent of the queue mode.
> +	 */
> +	ti->per_io_data_size = multipath_per_bio_data_size();
> 
>  	return 0;
> 
> -- 
> 2.43.0

This is not the proper way to fix this.  The initialization of
ti->per_io_data_size is conditional for good reason.  That your
contrived test purposely creates a malformed dm device (with an
inconsistent queue_mode, bio-based vs request-based) doesn't warrant
breaking code for all valid uses of it.

That you thought this a security issue is also a problem.

Nacked-by: Mike Snitzer <snitzer@kernel.org>
