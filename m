Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796284883;
	b=bYysZBAwPbJ8DTnzz5aQLQJfPSRwTxT4cDmqxKJ/ts0FVBm9I0clthIbLdBtYx+ittcN
	 m2GwnmW6Yz6jVC1EZU+GKdsfhU+eYkNtiNdxqe0++TdOA7JBIAnIAfHZvxCLQR6KoAh5Y
	 MbTqbu4HGqOL+Uu+8o0heWgus+2ge13wju4h1GLp+J+iujcxKNn5O5vgkYtAm+0Dd/dpe
	 Iy93nsI4QCkVcpxcLWtaunCORC3NNqc+PjToGxnouAsnpU0iqgtVQ3xZOi4SRsewuoLzn
	 ff+IxuWOwBUdFsrA5zy6OVUxXHAoWHIHCm7NzpdR9nS/pHUQ6fMmMJNRrJQIrrpKjOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796284883;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Spam-Flag:X-Spam-Level:
	 X-Spamd-Result:X-Spam-Score;
	bh=CiYGLEeSKR7UmQxQdQdY6HQVoO+uYqkR33diqPeSwWQ=;
	b=WdI0a47d/lWh9OCR/OgLhuSmnzPba+8wYj65M39QNanrI5lXWNTmJMhKSp4PI6BEBAz4
	 /Z4uTedIcdXPohXjX2a3Jgej1keSEttLUDSgQkvq9lK2SA6O3NMe1jn5wEn4LKMOfUIGh
	 LLM54PQbdJk7yInDnWwTmXVcd0rx4IUtQHXt5CygCkUY7fJATf7wzrY1A1FD5K8UBR5fE
	 hNFE9QODXl5IVkEz8qrakhW+xnngAv966etYTOlwVFcobnTjyA52yxb6ec098hjU0dtp/
	 9vNSnVo2HZMF8VjSJJW2nE37ZDTlhM1EOr9nqz1iDCf9oxPprH/7Cq7zJDs+cj9BtXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=zqAYtpQa;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=RkgcOrUS;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=zqAYtpQa;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=RkgcOrUS;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EF25606A322
	for <dm-devel@lists.linux.dev>; Thu,  3 Dec 2026 08:01:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EF25606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=zqAYtpQa;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=RkgcOrUS;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=zqAYtpQa;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=RkgcOrUS
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 9B37D5C781;
	Thu,  3 Dec 2026 08:01:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796284880; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=CiYGLEeSKR7UmQxQdQdY6HQVoO+uYqkR33diqPeSwWQ=;
	b=zqAYtpQayufskrFUs5UXmjjLrE5zwXai1v/+0dfmiu5Fcx6YfurDy/8pwK2Tz1Bih8ZujC
	f58A4yt0D3tFfTpuQ3QMJSgax4roZRbCen5vxPna90QL5/p2Fz62WkiBxK1hY500tezKH4
	FbTcssEI5hbhewcbwqSYbAYeC3Gk6OY=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796284880;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=CiYGLEeSKR7UmQxQdQdY6HQVoO+uYqkR33diqPeSwWQ=;
	b=RkgcOrUSzCUTeBxKIx5tjOvXkCvREX3F1rJC7A6DYLizKFVsVDnGCI4IhfbXPsxztT6ZJH
	sLbqBcj7sYfvGcCg==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796284880; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=CiYGLEeSKR7UmQxQdQdY6HQVoO+uYqkR33diqPeSwWQ=;
	b=zqAYtpQayufskrFUs5UXmjjLrE5zwXai1v/+0dfmiu5Fcx6YfurDy/8pwK2Tz1Bih8ZujC
	f58A4yt0D3tFfTpuQ3QMJSgax4roZRbCen5vxPna90QL5/p2Fz62WkiBxK1hY500tezKH4
	FbTcssEI5hbhewcbwqSYbAYeC3Gk6OY=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796284880;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=CiYGLEeSKR7UmQxQdQdY6HQVoO+uYqkR33diqPeSwWQ=;
	b=RkgcOrUSzCUTeBxKIx5tjOvXkCvREX3F1rJC7A6DYLizKFVsVDnGCI4IhfbXPsxztT6ZJH
	sLbqBcj7sYfvGcCg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 239C2134F6;
	Thu,  3 Dec 2026 08:01:20 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id 6ayCOc8hEWv5BQAAD6G6ig
	(envelope-from <hare@suse.de>); Thu, 03 Dec 2026 08:01:20 +0000
Message-ID: <900973fd-f91a-4645-817e-b9f7b308c3cf@suse.de>
Date: Thu, 3 Dec 2026 09:01:19 +0100
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/3] dm zoned: check the metadata zones before recovering
 a metadata set
To: Yingjie Wang <x-professor@outlook.com>, Alasdair Kergon <agk@redhat.com>,
 Mike Snitzer <snitzer@kernel.org>, Mikulas Patocka <mpatocka@redhat.com>,
 Benjamin Marzinski <bmarzins@redhat.com>
Cc: "dm-devel@lists.linux.dev" <dm-devel@lists.linux.dev>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
 Damien Le Moal <dlemoal@kernel.org>, Dan Carpenter <error27@gmail.com>,
 "stable@vger.kernel.org" <stable@vger.kernel.org>
References: <20261130161425.3535695-1-x-professor@outlook.com>
 <20261130161707.3536733-1-x-professor@outlook.com>
Content-Language: en-US
From: Hannes Reinecke <hare@suse.de>
In-Reply-To: <20261130161707.3536733-1-x-professor@outlook.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Spam-Flag: NO
X-Spam-Level: 
X-Spamd-Result: default: False [-13.29 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	XM_UA_NO_VERSION(0.01)[];
	URIBL_BLOCKED(0.00)[imap1.dmz-prg2.suse.org:helo,outlook.com:email,suse.de:email];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	FREEMAIL_TO(0.00)[outlook.com,redhat.com,kernel.org];
	ARC_NA(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	MIME_TRACE(0.00)[0:+];
	TO_DN_EQ_ADDR_SOME(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com,outlook.com];
	RCVD_TLS_ALL(0.00)[];
	TO_DN_SOME(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[lists.linux.dev,vger.kernel.org,kernel.org,gmail.com];
	RCVD_COUNT_TWO(0.00)[2];
	RCPT_COUNT_SEVEN(0.00)[10];
	MID_RHS_MATCH_FROM(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[outlook.com:email,imap1.dmz-prg2.suse.org:helo,suse.de:email]
X-Spam-Score: -13.29

On 11/30/26 5:17 PM, Yingjie Wang wrote:
> dmz_ctr_metadata() verifies that the zones of both metadata sets exist
> and are random or cache zones, but only after dmz_load_sb() has
> returned.  By then, dmz_recover_mblocks() may already have written to
> these zones.
> 
> The position of the secondary superblock is not checked against the
> number of metadata zones it describes either.  If
> dmz_lookup_secondary_sb() finds it in the first zone searched and it
> describes two metadata zones per set, for example, recovering the
> primary set overwrites the secondary superblock that it is recovering
> from, and the table is loaded.
> 
> Move the zone checks to dmz_check_sb(), and also check there that the
> zones are on the device that holds the metadata and that the secondary
> superblock is where it is expected to be.  Volumes formatted with dmzadm
> are not affected, because it places the secondary set right after the
> primary one and requires both to fit on that device.
> 
> This is needed before fixing dmz_lookup_secondary_sb().  Otherwise, more
> superblocks would be found and used for recovery without these checks.
> 
> Fixes: 3b1a94c88b79 ("dm zoned: drive-managed zoned block device target")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yingjie Wang <x-professor@outlook.com>
> ---
>   drivers/md/dm-zoned-metadata.c | 35 +++++++++++++++++++++-------------
>   1 file changed, 22 insertions(+), 13 deletions(-)
> 
> diff --git a/drivers/md/dm-zoned-metadata.c b/drivers/md/dm-zoned-metadata.c
> index 1168537bb70d..91cc8d28e524 100644
> --- a/drivers/md/dm-zoned-metadata.c
> +++ b/drivers/md/dm-zoned-metadata.c
> @@ -974,7 +974,7 @@ static int dmz_check_sb(struct dmz_metadata *zmd, struct dmz_sb *dsb,
>   {
>   	struct dmz_super *sb = dsb->sb;
>   	struct dmz_dev *dev = dsb->dev;
> -	unsigned int nr_meta_zones, nr_data_zones;
> +	unsigned int nr_meta_zones, nr_data_zones, i;
>   	u32 crc, stored_crc;
>   	u64 gen, sb_block;
>   
> @@ -1059,6 +1059,27 @@ static int dmz_check_sb(struct dmz_metadata *zmd, struct dmz_sb *dsb,
>   		return -ENXIO;
>   	}
>   
> +	/* The secondary set immediately follows the primary set */
> +	if (dsb == &zmd->sb[1] &&
> +	    dsb->zone->id != zmd->sb[0].zone->id + nr_meta_zones) {
> +		dmz_dev_err(dev, "Invalid secondary superblock zone %u",
> +			    dsb->zone->id);
> +		return -ENXIO;
> +	}
> +
> +	for (i = 0; i < nr_meta_zones << 1; i++) {
> +		struct dm_zone *zone = dmz_get(zmd, zmd->sb[0].zone->id + i);
> +
> +		if (!zone || zone->dev != dev) {
> +			dmz_dev_err(dev, "metadata zone %u not present", i);
> +			return -ENXIO;
> +		}
> +		if (!dmz_is_rnd(zone) && !dmz_is_cache(zone)) {
> +			dmz_dev_err(dev, "metadata zone %u is not random", i);
> +			return -ENXIO;
> +		}
> +	}
> +
>   	if (!le32_to_cpu(sb->nr_reserved_seq) ||
>   	    le32_to_cpu(sb->nr_reserved_seq) >= (zmd->nr_useable_zones - nr_meta_zones)) {
>   		dmz_dev_err(dev, "Invalid number of reserved sequential zones");
> @@ -2900,18 +2921,6 @@ int dmz_ctr_metadata(struct dmz_dev *dev, int num_dev,
>   	/* Set metadata zones starting from sb_zone */
>   	for (i = 0; i < zmd->nr_meta_zones << 1; i++) {
>   		zone = dmz_get(zmd, zmd->sb[0].zone->id + i);
> -		if (!zone) {
> -			dmz_zmd_err(zmd,
> -				    "metadata zone %u not present", i);
> -			ret = -ENXIO;
> -			goto err;
> -		}
> -		if (!dmz_is_rnd(zone) && !dmz_is_cache(zone)) {
> -			dmz_zmd_err(zmd,
> -				    "metadata zone %d is not random", i);
> -			ret = -ENXIO;
> -			goto err;
> -		}
>   		set_bit(DMZ_META, &zone->flags);
>   	}
>   	/* Load mapping table */

But now the second iteration looks odd. Surely dmz_get() can fail here, 
no? But can't we move the 'set_bit' call in the first iteration?

Cheers,

Hannes
-- 
Dr. Hannes Reinecke                  Kernel Storage Architect
hare@suse.de                                +49 911 74053 688
SUSE Software Solutions GmbH, Frankenstr. 146, 90461 Nürnberg
HRB 36809 (AG Nürnberg), GF: I. Totev, A. McDonald, W. Knoblich
