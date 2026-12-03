Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796284701;
	b=bXjO+7j4R98B4yYIiwWLEIxj2m6yODJJssn1TeLMFzouLlSb1X8eZidV5mlstPdlzRRF
	 21VfJs8uZU2DEa1Oh5I4h6OXr1ueqUb9kfh4CwdkbnHD5SpdXPOitYT4ZIQIVXcXvdhHE
	 S1/xOF9SIkxHv3cuaJFFD5/YQuHLCKqLNGQ0YCW70sjeJCWxph3uwhdNkb7czAGl798Tk
	 mBmzAYUq9jj5iF4lJcgwFWAImxvwKL0VX8WN7XvdDCGxatE/3JaGGderbnFV2gBxQYCSq
	 TJdUI2rOjja3T2oHGjTc2m2GMcit+4RgrPkPBImabwGL842TTusbBqsMQWZqm37RXig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796284701;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Spam-Flag:X-Spam-Level:
	 X-Spamd-Result:X-Spam-Score;
	bh=fuUSnFQj3U3Ypl1MB1ilfJ28HDaxKrt0wUdE+x7yOGU=;
	b=1LWVOgKafHchtKU0hT388le/Bx+Os0Yj0+7m32K10/xyyD64vX32Tq1xpuqSDKd1/Xsj
	 hWey3jqt5uNKjrYc6x1c/zQzys0BuPb2KYJCouU6lu2qzvvycXejv0zLvUdF0f9c98kSb
	 1V1RSU/qUU2KqwQ+O7OA6PKSzeQqyo6yFIwXd9WjjaPSxUctOGLIxOeDSQvLSNM5CYbmn
	 NReiWt8tdHbzVZXLWoCPImG//ix5WXogTFaDA1dSULe2i4k5U5V0ZZB9LwXHgurcapudX
	 cXL4dmQWtX6i8icU3XOL4K+Y5QDtCbbCyy5rzDm6HbEylaTqN+dvfhyfmmMq9Ns+Upw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=gcpIthNd;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=luqCa3Un;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=W7K6Xi2Q;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=XhGISvHZ;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E13D606A32C
	for <dm-devel@lists.linux.dev>; Thu,  3 Dec 2026 07:58:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E13D606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=gcpIthNd;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=luqCa3Un;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=W7K6Xi2Q;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=XhGISvHZ
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id EE9E820517;
	Thu,  3 Dec 2026 07:58:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796284699; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=fuUSnFQj3U3Ypl1MB1ilfJ28HDaxKrt0wUdE+x7yOGU=;
	b=gcpIthNdjz3YlxVKbN2MBhdQzaO2O3fsWosh+VbkJZztNB4brh09BkF/DjuOtxQSKlkj++
	LLuv4l0lxv9rqs/HAPrQkH5ssPiSHK9Kj2CHyHHdhg60xR75hNPtz1S1T2OcDopL51LTpq
	xkhlL13K3znj/E6AQheAmYFlfJnhCfM=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796284699;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=fuUSnFQj3U3Ypl1MB1ilfJ28HDaxKrt0wUdE+x7yOGU=;
	b=luqCa3UnBrLX3wJcOSh9Ojqb4ZzKC3LjicHKEq5jw2zhWeNB0Cr/WYLyyXZXca8OuFrDZw
	fnsSfCIVONAu+HBQ==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796284697; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=fuUSnFQj3U3Ypl1MB1ilfJ28HDaxKrt0wUdE+x7yOGU=;
	b=W7K6Xi2QWc1APTagPN0BC7YdcD8Y4NkCjMXQHFZT5dH2nxzFkxX1ChUkAHkaBrxC6fMlr5
	uHQ0C0qeWTEmYEklG4Epe9rMOHMvzSrVMuM/z5uKz8v9sIluOEVEJVXoLEcoFM/lnpim5p
	XkUmpcgLL6QwgRbxMS/LsAMdnwmvgVs=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796284697;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=fuUSnFQj3U3Ypl1MB1ilfJ28HDaxKrt0wUdE+x7yOGU=;
	b=XhGISvHZAXTtCZb3NrT6YaQO5Z593zyfuffgwosmne3Zr+0TKLCQnUBZ/shu9XjG6R/axs
	R5c0jND1xxRFBAAA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 7DF4A134F6;
	Thu,  3 Dec 2026 07:58:17 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id jDbYERkhEWubAgAAD6G6ig
	(envelope-from <hare@suse.de>); Thu, 03 Dec 2026 07:58:17 +0000
Message-ID: <2a90a1ed-2e16-4c73-aeec-8e985f7681b6@suse.de>
Date: Thu, 3 Dec 2026 08:58:16 +0100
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
Subject: Re: [PATCH 1/3] dm zoned: fix invalid free when reading a tertiary
 superblock fails
To: Yingjie Wang <x-professor@outlook.com>, Alasdair Kergon <agk@redhat.com>,
 Mike Snitzer <snitzer@kernel.org>, Mikulas Patocka <mpatocka@redhat.com>,
 Benjamin Marzinski <bmarzins@redhat.com>
Cc: "dm-devel@lists.linux.dev" <dm-devel@lists.linux.dev>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
 Damien Le Moal <dlemoal@kernel.org>, Dan Carpenter <error27@gmail.com>,
 "stable@vger.kernel.org" <stable@vger.kernel.org>
References: <20261130161425.3535695-1-x-professor@outlook.com>
 <20261130161700.3536656-1-x-professor@outlook.com>
Content-Language: en-US
From: Hannes Reinecke <hare@suse.de>
In-Reply-To: <20261130161700.3536656-1-x-professor@outlook.com>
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
	RCVD_TLS_ALL(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com,outlook.com];
	ARC_NA(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	TO_DN_EQ_ADDR_SOME(0.00)[];
	TO_DN_SOME(0.00)[];
	MIME_TRACE(0.00)[0:+];
	FREEMAIL_TO(0.00)[outlook.com,redhat.com,kernel.org];
	MID_RHS_MATCH_FROM(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[lists.linux.dev,vger.kernel.org,kernel.org,gmail.com];
	RCPT_COUNT_SEVEN(0.00)[10];
	FROM_EQ_ENVFROM(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:email,imap1.dmz-prg2.suse.org:helo,outlook.com:email]
X-Spam-Score: -13.29

On 11/30/26 5:17 PM, Yingjie Wang wrote:
> dmz_get_sb() does not leave a block to free when it fails.  If the read
> fails, it frees the block and sets sb->mblk to NULL.  If the allocation
> fails, it does not touch sb->mblk, which is either NULL or, after the
> first iteration of the loop, points to the block that was freed by the
> previous one.
> 
> dmz_load_sb() nevertheless calls dmz_free_mblock() in this case.  A
> read error on the first block of a zoned device therefore results in a
> NULL pointer dereference:
> 
>    (zoned1): Read tertiary super block failed
>    KASAN: null-ptr-deref in range [0x0000000000000040-0x0000000000000047]
> 
> An allocation failure can result in a double free, as reported by
> Smatch.
> 
> Remove the bogus dmz_free_mblock() call.
> 
> Fixes: 5d2c74f3ddc0 ("dm zoned: allocate temporary superblock for tertiary devices")
> Reported-by: Dan Carpenter <error27@gmail.com>
> Closes: https://lore.kernel.org/dm-devel/ahrruAVoUpDmh6Cf@stanley.mountain/
> Suggested-by: Dan Carpenter <error27@gmail.com>
> Cc: stable@vger.kernel.org
> Signed-off-by: Yingjie Wang <x-professor@outlook.com>
> ---
>   drivers/md/dm-zoned-metadata.c | 1 -
>   1 file changed, 1 deletion(-)
> 
> diff --git a/drivers/md/dm-zoned-metadata.c b/drivers/md/dm-zoned-metadata.c
> index f7aa04954d2f..1168537bb70d 100644
> --- a/drivers/md/dm-zoned-metadata.c
> +++ b/drivers/md/dm-zoned-metadata.c
> @@ -1327,7 +1327,6 @@ static int dmz_load_sb(struct dmz_metadata *zmd)
>   			if (ret) {
>   				dmz_dev_err(sb->dev,
>   					    "Read tertiary super block failed");
> -				dmz_free_mblock(zmd, sb->mblk);
>   				goto out_kfree;
>   			}
>   			ret = dmz_check_sb(zmd, sb, true);
> 

Reviewed-by: Hannes Reinecke <hare@kernel.org>

Cheers,

Hannes
-- 
Dr. Hannes Reinecke                  Kernel Storage Architect
hare@suse.de                                +49 911 74053 688
SUSE Software Solutions GmbH, Frankenstr. 146, 90461 Nürnberg
HRB 36809 (AG Nürnberg), GF: I. Totev, A. McDonald, W. Knoblich
