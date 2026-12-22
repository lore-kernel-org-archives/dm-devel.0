Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797951594;
	b=SCy6FjkHpkMexTqajDZDb4Hr4KGrC9jghLrINsrDYccF5aXzP5AtjdzxHFtzrK7bPQD0
	 GhQrdE5LThYt3X7QPt8LtpQTagq38J/VNif3kQF2nvbrJPPECdXu99evLa3TPVRTb/b7u
	 o2RHSXHeDvcaCeKrhSNp6UBrU1UFF3PH6XMAoxV+f6sr8CJ0YQd6JaHo830Ue7N9NLOK0
	 VFk4QUsMpjjrxREw9IabAOJVfZjQEsGJouoBznHbTJZFh/ywOL5iSpN7Nvhcs4PzaG3Yp
	 nKmOoPSEgP18n60HZjiLNnyqm2YOHi/yunaZvqCBZR37ct4dcS4PLubNMP78DFfjoPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797951594;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=JhHPu1qt07pl9+Lm5MjjbMCFUFl1+whHTwPuJNiTnFI=;
	b=4/9a5Ms903tc6fsjNEZyD4fQt7jWEqdL7CfCqN+JkIgy0HPQ+IQZlu4V1DE8WEMw1jjU
	 B1p3DC1+juBIvV1smiSPYTg2bAZsZFXvZiDu1rwTVcwSQ//fm4TfGRB2U2UKUFZPS8gFx
	 9dhI1hOUnOFBiQ07nuBGP7oFGx9oM2wYCkq6dcZRsBiTw24mTYaAVdBXkWK8q24g6+F5l
	 1qPEULu0JMUxlvnRu0NERw3eJfMBhPq2t3PZK/GtnpX7xBJjd9Tq3Sm2/eL4PNNF/c7yt
	 i7CWfNBQ+oRVmYdk+upE+cActrMlaMWXmTbODLCQ8iIa4LfzJGemFl2HbZQ9pb8wgJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BQrtNCgA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B158F606A333
	for <dm-devel@lists.linux.dev>; Tue, 22 Dec 2026 14:59:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BQrtNCgA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8D18C1F000D9;
	Tue, 22 Dec 2026 14:59:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797951594;
	bh=JhHPu1qt07pl9+Lm5MjjbMCFUFl1+whHTwPuJNiTnFI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=BQrtNCgAtSmY9Pvp2pLqUeMD6blvsed5nSE3jO6MgpuPb7N8k7CF/JnZwlvCwl2mL
	 vUsFoDruzq0TUHG0a9Q9T2EGudDe/+UQABERsqyyvfhKa6eGmMlo2kVdhodDKCJhJu
	 lWzMxV+pgyMqbiPw19q/KpqH9sYOgemMV1NiC2w1b8B7hd5Cfep9uBI2XEdyxOOyRw
	 D3JN+yF3ROQ6OMyv4BlSa65EBCV0nsFIxCDaU0yLshct1NTfM8mknqBRolnqSentUv
	 VRI79rL2DLTfSQkrDSed1T7IAXJMdGGCBJz875A4qFmBqNrMppV2Li9l+b3sPB6oAR
	 R0GnlniiXjfew==
Received: from johan by xi.lan with local (Exim 4.100.2)
	(envelope-from <johan@kernel.org>)
	id 1xg1LE-0000000GIYO-06NJ;
	Tue, 22 Dec 2026 15:59:52 +0100
Date: Tue, 22 Dec 2026 15:59:52 +0100
From: Johan Hovold <johan@kernel.org>
To: Zhucheng Zhong <249707737z@gmail.com>
Cc: Greg KH <gregkh@linuxfoundation.org>, dm-devel@lists.linux.dev,
	Alasdair Kergon <agk@redhat.com>, Mike Snitzer <snitzer@kernel.org>,
	Mikulas Patocka <mpatocka@redhat.com>
Subject: Re: dm-mpath: slab-out-of-bounds write in
 multipath_init_per_bio_data()
Message-ID: <ayqQaBqH0du9DZ44@hovoldconsulting.com>
References: <CAFme0OQa+t4z6GwaKbtg1x+xT3uFY20RH567K_axTS83px3Ygg@mail.gmail.com>
 <2026122125-playlist-hacksaw-dc09@gregkh>
 <CAFme0OQhEYfFfgpKp0vWqSe=x=VkNu1=a27i48+k_T=Snxw=yA@mail.gmail.com>
 <2026122259-fable-autopilot-84a4@gregkh>
 <aypHoj6oaTQ4Va56@hovoldconsulting.com>
 <aypMiWMWAEACeNXE@hovoldconsulting.com>
 <CAFme0OTKghZpECAZFfXv0RFYU8xSZdj96XStyTvHEQVaeba3Hg@mail.gmail.com>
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
In-Reply-To: <CAFme0OTKghZpECAZFfXv0RFYU8xSZdj96XStyTvHEQVaeba3Hg@mail.gmail.com>

On Tue, Dec 22, 2026 at 06:47:59AM -0800, Zhucheng Zhong wrote:

> From: Zhucheng Zhong <249707737z@gmail.com>
> Date: Tue, 22 Dec 2026 14:50:00 +0000
> Subject: [PATCH v2] dm mpath: always set per_io_data_size to the full
> per-bio-data size
> 
> multipath_init_per_bio_data() unconditionally uses the full per-bio-data
> size:
> 
> 	return dm_per_bio_data(bio, multipath_per_bio_data_size());
> 
> i.e. sizeof(struct dm_mpath_io) + sizeof(struct dm_bio_details)
> (24 + 64 = 88 bytes), and then calls dm_bio_record() on the
> struct dm_bio_details that follows struct dm_mpath_io.

> Fixes: e83068a5faaf ("dm mpath: add optional \"queue_mode\" feature")
> Reported-by: Zhucheng Zhong <249707737z@gmail.com>
> Signed-off-by: Zhucheng Zhong <249707737z@gmail.com>
> ---
>  drivers/md/dm-mpath.c | 8 ++++----
>  1 file changed, 4 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/md/dm-mpath.c b/drivers/md/dm-mpath.c
> index d2e94b96d2e4..ad8d3bc4e79d 100644
> --- a/drivers/md/dm-mpath.c
> +++ b/drivers/md/dm-mpath.c
> @@ -1266,10 +1266,11 @@ static int multipath_ctr(struct dm_target *ti,
> unsigned int argc, char **argv)

This patch is corrupt (line-wrapped) and cannot be applied.

Try sending the patch to yourself first (e.g. using git-send-email) and
make sure you can apply it with git-am.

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

Johan
