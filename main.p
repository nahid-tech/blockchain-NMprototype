import hashlib
import json
import time
from datetime import datetime


# ==============================
# BLOCK CLASS
# ==============================

class Block:
    def __init__(self, index, timestamp, data, previous_hash):
        self.index = index
        self.timestamp = timestamp
        self.data = data
        self.previous_hash = previous_hash
        self.hash = self.calculate_hash()

    def calculate_hash(self):
        block_string = json.dumps({
            "index": self.index,
            "timestamp": self.timestamp,
            "data": self.data,
            "previous_hash": self.previous_hash
        }, sort_keys=True).encode()

        return hashlib.sha256(block_string).hexdigest()


# ==============================
# BLOCKCHAIN CLASS
# ==============================

class Blockchain:
    def __init__(self):
        self.chain = [self.create_genesis_block()]

    def create_genesis_block(self):
        return Block(
            0,
            str(datetime.now()),
            {"message": "Genesis Block"},
            "0"
        )

    def get_latest_block(self):
        return self.chain[-1]

    def add_block(self, data):
        latest_block = self.get_latest_block()

        new_block = Block(
            index=latest_block.index + 1,
            timestamp=str(datetime.now()),
            data=data,
            previous_hash=latest_block.hash
        )

        self.chain.append(new_block)

    def is_chain_valid(self):
        for i in range(1, len(self.chain)):

            current_block = self.chain[i]
            previous_block = self.chain[i - 1]

            if current_block.hash != current_block.calculate_hash():
                return False

            if current_block.previous_hash != previous_block.hash:
                return False

        return True

    def display_chain(self):
        for block in self.chain:
            print("\n==============================")
            print(f"Block Index: {block.index}")
            print(f"Timestamp  : {block.timestamp}")
            print(f"Data       : {json.dumps(block.data, indent=4)}")
            print(f"Hash       : {block.hash}")
            print(f"Prev Hash  : {block.previous_hash}")
            print("==============================")


# ==============================
# NUCLEAR MATERIAL FUNCTIONS
# ==============================

def register_material(blockchain, material_id, material_type,
                      quantity, enrichment, supplier):

    data = {
        "event": "Material Registration",
        "material_id": material_id,
        "material_type": material_type,
        "quantity": quantity,
        "enrichment_level": enrichment,
        "supplier": supplier,
        "status": "Registered"
    }

    blockchain.add_block(data)


def transfer_material(blockchain, material_id,
                      sender, receiver, location):

    data = {
        "event": "Custody Transfer",
        "material_id": material_id,
        "sender": sender,
        "receiver": receiver,
        "location": location,
        "status": "Transferred"
    }

    blockchain.add_block(data)


def shipment_monitoring(blockchain, material_id,
                        gps_location, radiation_level,
                        seal_status):

    data = {
        "event": "IoT Shipment Monitoring",
        "material_id": material_id,
        "gps_location": gps_location,
        "radiation_level": radiation_level,
        "seal_status": seal_status,
        "timestamp": str(datetime.now())
    }

    blockchain.add_block(data)


def facility_receipt(blockchain, material_id,
                     facility_name, condition):

    data = {
        "event": "Facility Receipt Confirmation",
        "material_id": material_id,
        "facility": facility_name,
        "condition": condition,
        "status": "Verified"
    }

    blockchain.add_block(data)


def waste_disposal(blockchain, waste_id,
                   original_material_id,
                   storage_facility):

    data = {
        "event": "Waste Disposal",
        "waste_id": waste_id,
        "original_material_id": original_material_id,
        "storage_facility": storage_facility,
        "status": "Stored Safely"
    }

    blockchain.add_block(data)


# ==============================
# MAIN PROGRAM
# ==============================

if __name__ == "__main__":

    nuclear_chain = Blockchain()

    # Step 1: Register Nuclear Material
    register_material(
        nuclear_chain,
        material_id="U-235-001",
        material_type="Enriched Uranium",
        quantity="100 kg",
        enrichment="4.5%",
        supplier="Authorized Uranium Supplier"
    )

    # Step 2: Transfer Material
    transfer_material(
        nuclear_chain,
        material_id="U-235-001",
        sender="Authorized Uranium Supplier",
        receiver="Nuclear Power Plant",
        location="Transport Route A"
    )

    # Step 3: IoT Monitoring
    shipment_monitoring(
        nuclear_chain,
        material_id="U-235-001",
        gps_location="24.123N, 90.456E",
        radiation_level="Normal",
        seal_status="Intact"
    )

    # Step 4: Facility Confirmation
    facility_receipt(
        nuclear_chain,
        material_id="U-235-001",
        facility_name="Rooppur Nuclear Power Plant",
        condition="Safe and Verified"
    )

    # Step 5: Waste Disposal Tracking
    waste_disposal(
        nuclear_chain,
        waste_id="WASTE-001",
        original_material_id="U-235-001",
        storage_facility="National Radioactive Waste Storage Facility"
    )

    # Display Blockchain
    nuclear_chain.display_chain()

    # Validate Blockchain
    print("\nBlockchain Validity:", nuclear_chain.is_chain_valid())
