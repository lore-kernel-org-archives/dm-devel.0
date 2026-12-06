Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.204
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796583369;
	b=wxEDUKeRl6ARoNUoRUoZSSH5z4jr6DE6hg26ZlW5nKS8BnV3y6eisHHl+2TFT1eAUsnD
	 Je4NJk9gO0WhpIdvMkR9bLQgB1qCS2R9jf3yytGH5mt4VamLHjaPkhsQYI6Dl0tJjBi7Z
	 XFhtq7uUMKONbZSheQOscoGYl3NVqIAFI+aXqlfnpziLq99FfPYZJx7Tlv9owV4vuG3ET
	 rBmeS9nztNfgUGPy+ODFuaRj1GFINHe/0YYzBh29yw4/whBj+/zciIpl0aOuaje/goNMG
	 a/LYLNTD2qWYLcChnM3ce5TGE5BffzUoPzesC7+OloPsqRkBk4KdiN9HXtnlkB04+Gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796583369;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=q3VdfrPzsNGDawLqInLIZEUleAdtZZYreRINbf7c1/4=;
	b=wGe+G5oE9ZVnpEIRrwbzOwsj4gwQMSIuIRx/ECXTZjpd+YWvWtsJIV2U7I8I+whRhmmQ
	 6NSfkL2g/+Mrx91+vk+o5K38KkvwEA+uJdGM2VTK01phMXsMXtJmH27wfCvymnfakVos3
	 rD5A/fGwvTNWDEPm1c6dcFnOC350TOBazNVv5j8jbGU/ygFWpYs7+bS1j5ee4gK/SaVbS
	 itejlcd8tvKo9UOOub7cXETHnX4tOXsfW/Gj0c8XLyx4YMLJQqhcVbZxOBQH9SEWsIDPW
	 8YolLTQ9UTD343nRu7QfXJJ1SqdGk1nfQEpwi401x1WmfxPeR4wWIbtttovvoqcAuIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=KLvQUQxV;
	arc=none smtp.remote-ip=95.215.58.204
Received: from mta1.migadu.com (out-204.mta1.migadu.com [95.215.58.204])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75AA7606A322
	for <dm-devel@lists.linux.dev>; Sun,  6 Dec 2026 18:56:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75AA7606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=KLvQUQxV
X-Envelope-To: dm-devel@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=qG/cK4fpI9i6ZgR+B5n8PuLsezYHgtPDPcR5G0nWjIE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796583366; v=1; x=1797188166;
 b=KLvQUQxVKeA6z7kE2V3zxSwYxefIXHX54oNINdPkWx0DrTDQZ+04mmQdivhcuOTGQh4HOISu
 wK9rncGj1NOTGvHiATWH7dwx0e7u6ob2hGGacgAnDJjSFO9qkpF2V/oV0QHDMqtDQ+7cbXjS8ye
 Yqwo1TP8r9Ma5cB5bofymo6Y=
X-Envelope-To: dm-devel@lists.linux.dev
Received: by mta11.migadu.com with ESMTPS id 82cfa5d299d7689a;
	Sun, 06 Dec 2026 18:56:06 +0000
X-Mizu-Trace-ID: 82cfa5d299d7689a
X-Migadu-Flow: FLOW_OUT
Message-ID: <ee767fdb-c228-49ea-a72d-14ca6940fc54@linux.dev>
Date: Sun, 6 Dec 2026 18:56:05 +0000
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
Subject: Re: [PATCH v9 21/29] scsi-multipath: add
 scsi_mpath_{start,end}_request()
To: sashiko-reviews@lists.linux.dev, james.bottomley@hansenpartnership.com,
 mkp@kernel.org
Cc: hare@suse.com, linux-nvme@lists.infradead.org,
 linux-scsi@vger.kernel.org, snitzer@kernel.org, jmeneghi@redhat.com,
 bmarzins@redhat.com, dm-devel@lists.linux.dev, hch@lst.de,
 michael.christie@oracle.com
References: <20261108204733.557995-1-john.garry@linux.dev>
 <20261108204733.557995-22-john.garry@linux.dev>
 <sashiko-outbox-204075@kernel.org>
Content-Language: en-US
From: John Garry <john.garry@linux.dev>
In-Reply-To: <sashiko-outbox-204075@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/8/26 21:28, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] scsi: multipath: premature bio completion in
>    scsi_mpath_end_request()
> - [Medium] scsi-multipath: mismatched bdev I/O accounting in
>    scsi_mpath_end_request()
> --
> 
> commit 29255340e39c30a34f5cb1da674871fdd2c627ea
> Author: John Garry <john.garry@linux.dev>
> 
> scsi-multipath: add scsi_mpath_{start,end}_request()
> 
> This commit adds scsi_mpath_start_request() and scsi_mpath_end_request()
> to track per-host active multipath requests for the queue-depth I/O policy
> and perform block device I/O accounting on multipath requests.
> 
>> diff --git a/drivers/scsi/scsi_multipath.c b/drivers/scsi/scsi_multipath.c
>> index 2f47c39d82936..93a4545f1dbf7 100644
>> --- a/drivers/scsi/scsi_multipath.c
>> +++ b/drivers/scsi/scsi_multipath.c
>> @@ -545,6 +545,75 @@ void scsi_mpath_put_head(struct scsi_mpath_head *scsi_mpath_head)
>>   }
>>   EXPORT_SYMBOL_GPL(scsi_mpath_put_head);
>>   
>> +void scsi_mpath_start_request(struct request *req)
>> +{
>> +	struct scsi_cmnd *scmd = blk_mq_rq_to_pdu(req);
>> +	struct scsi_device *sdev = scmd->device;
>> +	struct scsi_mpath_device *scsi_mpath_dev = sdev->scsi_mpath_dev;
>> +	struct scsi_mpath_head *scsi_mpath_head =
>> +				scsi_mpath_dev->scsi_mpath_head;
>> +	struct bio *clone = req->bio, *master;
>> +	struct mpath_head *mpath_head = &scsi_mpath_head->mpath_head;
>> +	struct gendisk *disk = mpath_head->disk;
>> +
>> +	if (mpath_qd_iopolicy(&scsi_mpath_head->iopolicy) &&
>> +	    !(scmd->flags & SCMD_MPATH_CNT_ACTIVE)) {
>> +		struct Scsi_Host *shost = sdev->host;
>> +
>> +		atomic_inc(&shost->mpath_nr_active);
>> +		scmd->flags |= SCMD_MPATH_CNT_ACTIVE;
>> +	}
>> +
>> +	if (blk_rq_is_passthrough(req) || !blk_queue_io_stat(disk->queue))
>> +		return;
>> +
>> +	if (!clone) {
>> +		scmd->flags &= ~SCMD_MPATH_IO_STATS;
>> +		return;
>> +	}
>> +
>> +	if (scmd->flags & SCMD_MPATH_IO_STATS)
>> +		return;
>> +
>> +	master = clone->bi_private;
>> +
>> +	scmd->flags |= SCMD_MPATH_IO_STATS;
>> +	scmd->start_time = bdev_start_io_acct(master->bi_bdev, req_op(req),
>> +				jiffies);
>> +	scmd->start_bytes = blk_rq_bytes(req);
>> +}
>> +
>> +bool scsi_mpath_end_request(struct request *req, blk_status_t error,
>> +				unsigned int nr_bytes)
>> +{
>> +	struct scsi_cmnd *scmd = blk_mq_rq_to_pdu(req);
>> +	struct scsi_device *sdev = scmd->device;
>> +	struct block_device *bi_bdev = NULL;
>> +
>> +	if (scmd->flags & SCMD_MPATH_IO_STATS) {
>> +		struct bio *clone = req->bio, *master = clone->bi_private;
>> +
>> +		bi_bdev = master->bi_bdev;
>> +	}
> 
> [Severity: Medium]
> Can scsi_mpath_start_request() and scsi_mpath_end_request() account I/O
> against different block_device structures when a merged request completes
> partially?
> 
> scsi_mpath_clone_bio() directs all clone bios to the underlying path
> disk's part0 while storing the original bio in clone->bi_private.
> Contiguous clone bios from adjacent partitions on mpath_head->disk can
> therefore be merged into a single request on sdev->request_queue.
> 
> When that request starts, scsi_mpath_start_request() calls
> bdev_start_io_acct() on the first bio's master->bi_bdev and sets
> SCMD_MPATH_IO_STATS.  If a partial completion advances req->bio past the
> first bio (returning true from blk_update_request()), the final call to
> scsi_mpath_end_request() re-derives bi_bdev from the remaining bio's
> master->bi_bdev and calls bdev_end_io_acct() on the second partition,
> leaking in_flight on the first partition and underflowing it on the
> second.
> 
> Accounting against mpath_head->disk->part0 in both functions (or saving
> the accounted block_device) would keep the start and end calls paired.

No, that is no good as we want to account for the mpath_head->disk 
paritions individually. I need to consider this further.

> 
>> +
>> +	if (blk_update_request(req, error, nr_bytes))
>> +		return true;
>> +
>> +	if (scmd->flags & SCMD_MPATH_CNT_ACTIVE) {
>> +		struct Scsi_Host *shost = sdev->host;
>> +
>> +		atomic_dec_if_positive(&shost->mpath_nr_active);
>> +	}
>> +
>> +	if (!(scmd->flags & SCMD_MPATH_IO_STATS))
>> +		return false;
>> +	bdev_end_io_acct(bi_bdev, req_op(req),
>> +			 scmd->start_bytes >> SECTOR_SHIFT,
>> +			 scmd->start_time);
>> +
>> +	return false;
>> +}
> 
> [Severity: Medium]
> Does calling blk_update_request() before updating shost->mpath_nr_active
> and calling bdev_end_io_acct() complete master_bio too early?
> 
> blk_update_request() runs bio_endio(clone) -> scsi_mpath_clone_end_io(),
> which either schedules mpath_head->requeue_work on a path error or calls
> bio_endio(master_bio).  Because mpath_head->disk is bio-based,
> __submit_bio() drops its queue reference as soon as
> mpath_bdev_submit_bio() returns, so nothing pins bi_bdev once master_bio
> completes:
> 
> CPU0                                  CPU1
> scsi_mpath_end_request()
>    blk_update_request()
>      ...
>        scsi_mpath_clone_end_io()
>          bio_endio(master_bio)
>                                        blkdev_put()
>                                        bdev_del_partition()
>                                          ...
>                                          bdev_free_inode()
>                                            free_percpu(bdev->bd_stats)
>    bdev_end_io_acct(bi_bdev, ...)
>      <-- use-after-free on bi_bdev

This seems s very unlikely scenario, but maybe we need to take a 
reference of the bi_bdev until the accounting is done.

> 
> In addition, when scsi_mpath_clone_end_io() triggers failover or a
> caller immediately submits dependent I/O under MPATH_IOPOLICY_QD,
> mpath_queue_depth_path() reads shost->mpath_nr_active before this request
> has decremented it.

That is not important, as there would be no visible performance impact.

> 



